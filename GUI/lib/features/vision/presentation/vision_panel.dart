import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:video_player/video_player.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/custom_panel.dart';
import '../../../mock/mock_database.dart';
import '../data/snapshot_storage.dart';

class VisionPanel extends StatefulWidget {
  const VisionPanel({super.key});

  @override
  State<VisionPanel> createState() => _VisionPanelState();
}

class _VisionPanelState extends State<VisionPanel> {
  static final Uri _videoUri = Uri.parse(
    'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
  );
  static const Offset _snapshotCoordinates = Offset(0.5, 0.5);

  final GlobalKey _frameKey = GlobalKey();
  final MockDatabase _database = MockDatabase.instance;
  late final VideoPlayerController _controller;
  String? _videoError;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(_videoUri);
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      await _controller.initialize();
      await _controller.setLooping(true);
      await _controller.play();
      if (mounted) setState(() {});
    } on Exception catch (error) {
      if (mounted) setState(() => _videoError = error.toString());
    } on UnimplementedError catch (error) {
      if (mounted) setState(() => _videoError = error.toString());
    }
  }

  Future<void> _takeSnapshot() async {
    final renderObject = _frameKey.currentContext?.findRenderObject();
    if (renderObject is! RenderRepaintBoundary) {
      _showMessage('Kamera görüntüsü hazır değil.', isError: true);
      return;
    }

    setState(() => _isSaving = true);
    try {
      final image = await renderObject.toImage(pixelRatio: 1.5);
      try {
        final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
        if (byteData == null) {
          _showMessage('Fotoğraf verisi oluşturulamadı.', isError: true);
          return;
        }

        final timestamp = DateTime.now();
        final imagePath = await saveSnapshotImage(
          byteData.buffer.asUint8List(
            byteData.offsetInBytes,
            byteData.lengthInBytes,
          ),
          'snapshot_${timestamp.microsecondsSinceEpoch}.png',
        );
        _database.addSnapshot(
          SnapshotModel(
            imagePath: imagePath,
            timestamp: timestamp,
            x: _snapshotCoordinates.dx,
            y: _snapshotCoordinates.dy,
          ),
        );
        _showMessage('Fotoğraf kaydedildi.');
      } finally {
        image.dispose();
      }
    } on Exception catch (error) {
      _showMessage('Fotoğraf kaydedilemedi: $error', isError: true);
    } on FlutterError catch (error) {
      _showMessage('Fotoğraf kaydedilemedi: $error', isError: true);
    } on UnsupportedError catch (error) {
      _showMessage('Fotoğraf kaydedilemedi: $error', isError: true);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _showMessage(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? AppColors.red : AppColors.green,
        ),
      );
  }

  @override
  void dispose() {
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isInitialized = _controller.value.isInitialized;

    return CustomPanel(
      title: 'YAPAY ZEKA VİZYON VE KAMERA',
      trailing: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, color: AppColors.red, size: 8),
          SizedBox(width: 6),
          Text(
            'CANLI',
            style: TextStyle(
              color: AppColors.red,
              fontSize: 9,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1.55,
            child: RepaintBoundary(
              key: _frameKey,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final height = constraints.maxHeight;
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        Container(color: const Color(0xFF0A1117)),
                        if (isInitialized)
                          Positioned.fill(
                            child: FittedBox(
                              fit: BoxFit.cover,
                              child: SizedBox(
                                width: _controller.value.size.width,
                                height: _controller.value.size.height,
                                child: VideoPlayer(_controller),
                              ),
                            ),
                          )
                        else
                          Center(
                            child: _videoError == null
                                ? const CircularProgressIndicator(
                                    color: AppColors.cyan,
                                    strokeWidth: 2,
                                  )
                                : const Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.videocam_off_outlined,
                                        color: AppColors.muted,
                                        size: 28,
                                      ),
                                      SizedBox(height: 6),
                                      Text(
                                        'Video akışı açılamadı',
                                        style: TextStyle(
                                          color: AppColors.muted,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        Positioned.fill(
                          child: CustomPaint(painter: _CameraGridPainter()),
                        ),
                        Positioned(
                          left: width * 0.31,
                          top: height * 0.19,
                          width: width * 0.31,
                          height: height * 0.61,
                          child: const _DetectionBox(
                            label: 'KİŞİ 98%',
                            color: AppColors.green,
                          ),
                        ),
                        Positioned(
                          left: width * 0.69,
                          top: height * 0.37,
                          width: width * 0.2,
                          height: height * 0.34,
                          child: const _DetectionBox(
                            label: 'NESNE 82%',
                            color: AppColors.amber,
                          ),
                        ),
                        const Positioned(
                          left: 12,
                          top: 10,
                          child: Text(
                            'CAM-01  •  1080P',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 9,
                              letterSpacing: 0.8,
                              shadows: [
                                Shadow(color: Colors.black, blurRadius: 4),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 6,
                          right: 6,
                          child: FilledButton.tonalIcon(
                            onPressed: _isSaving ? null : _takeSnapshot,
                            icon: _isSaving
                                ? const SizedBox(
                                    width: 14,
                                    height: 14,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(
                                    Icons.camera_alt_outlined,
                                    size: 15,
                                  ),
                            label: const Text('Fotoğraf Çek'),
                            style: FilledButton.styleFrom(
                              foregroundColor: AppColors.text,
                              backgroundColor: AppColors.panel.withValues(
                                alpha: 0.9,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              textStyle: const TextStyle(fontSize: 10),
                              visualDensity: VisualDensity.compact,
                            ),
                          ),
                        ),
                        const Positioned(
                          right: 12,
                          bottom: 10,
                          child: Text(
                            'AI TESPİTİ AKTİF',
                            style: TextStyle(
                              color: AppColors.green,
                              fontSize: 9,
                              letterSpacing: 0.4,
                              shadows: [
                                Shadow(color: Colors.black, blurRadius: 4),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Row(
            children: [
              Icon(Icons.auto_awesome, color: AppColors.cyan, size: 14),
              SizedBox(width: 6),
              Text(
                'AI analiz sistemi aktif',
                style: TextStyle(color: AppColors.muted, fontSize: 10),
              ),
              Spacer(),
              Text(
                '30 FPS',
                style: TextStyle(color: AppColors.text, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetectionBox extends StatelessWidget {
  const _DetectionBox({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 1.5),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Align(
        alignment: Alignment.topLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          color: color,
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF0B1015),
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class _CameraGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.22)
      ..strokeWidth = 1;
    for (var y = 8.0; y < size.height; y += 5) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
