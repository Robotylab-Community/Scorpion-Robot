import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../mock/mock_simulators.dart';
import '../../audio_logs/presentation/audio_logs_panel.dart';
import '../../controls/presentation/bottom_control_bar.dart';
import '../../face_database/presentation/face_database_panel.dart';
import '../../map/presentation/map_panel.dart';
import '../../telemetry/presentation/telemetry_panel.dart';
import '../../vision/presentation/vision_panel.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final MockRobotSimulator _simulator = MockRobotSimulator();
  String? _selectedFace = 'Alex Morgan';

  @override
  void dispose() {
    _simulator.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        body: SafeArea(
          child: AnimatedBuilder(
            animation: _simulator,
            builder: (context, _) => Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1600),
                      child: _DashboardHeader(isRunning: _simulator.isRunning),
                    ),
                  ),
                ),
                const TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  indicatorColor: AppColors.cyan,
                  labelColor: AppColors.cyan,
                  unselectedLabelColor: AppColors.muted,
                  tabs: [
                    Tab(
                      icon: Icon(Icons.dashboard_outlined),
                      text: 'Dashboard / Genel',
                    ),
                    Tab(icon: Icon(Icons.videocam_outlined), text: 'Vision'),
                    Tab(
                      icon: Icon(Icons.face_retouching_natural),
                      text: 'Face DB',
                    ),
                    Tab(icon: Icon(Icons.map_outlined), text: 'Map'),
                    Tab(icon: Icon(Icons.gamepad_outlined), text: 'Controls'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _DashboardTab(simulator: _simulator),
                      const _TabContent(child: VisionPanel()),
                      _TabContent(
                        child: FaceDatabasePanel(
                          selectedName: _selectedFace,
                          onSelect: (name) =>
                              setState(() => _selectedFace = name),
                        ),
                      ),
                      _TabContent(
                        child: MapPanel(
                          position: _simulator.position,
                          isRunning: _simulator.isRunning,
                        ),
                      ),
                      _TabContent(
                        child: BottomControlBar(
                          isRunning: _simulator.isRunning,
                          onToggleRunning: _simulator.toggleRunning,
                          onMove: _simulator.move,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardTab extends StatelessWidget {
  const _DashboardTab({required this.simulator});

  final MockRobotSimulator simulator;

  @override
  Widget build(BuildContext context) {
    final batteryPercentage = (simulator.batteryLevel * 100).round();
    return _TabContent(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final crossAxisCount = constraints.maxWidth >= 620 ? 2 : 1;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Robot durumu',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.text,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Scorpion robotunun canlı sistem özeti',
                style: TextStyle(color: AppColors.muted, fontSize: 12),
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 148,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _StatusCard(
                    title: 'BATARYA',
                    value: '%$batteryPercentage',
                    subtitle: 'Şarj seviyesi',
                    icon: Icons.battery_charging_full,
                    color: AppColors.green,
                    progress: simulator.batteryLevel,
                  ),
                  _StatusCard(
                    title: 'WI-FI SİNYALİ',
                    value: 'Güçlü',
                    subtitle: 'Bağlantı kalitesi: %92',
                    icon: Icons.wifi,
                    color: AppColors.cyan,
                    progress: 0.92,
                  ),
                  _StatusCard(
                    title: 'SİSTEM DURUMU',
                    value: simulator.isRunning ? 'Çevrim İçi' : 'Beklemede',
                    subtitle: simulator.isRunning
                        ? 'Robot göreve hazır'
                        : 'Robot hareketi duraklatıldı',
                    icon: simulator.isRunning
                        ? Icons.check_circle_outline
                        : Icons.pause_circle_outline,
                    color: simulator.isRunning
                        ? AppColors.green
                        : AppColors.amber,
                  ),
                  const _StatusCard(
                    title: 'ACİL DURUM',
                    value: 'Güvenli',
                    subtitle: 'Aktif acil durum yok',
                    icon: Icons.shield_outlined,
                    color: AppColors.green,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TelemetryPanel(simulator: simulator),
              const SizedBox(height: 16),
              const AudioLogsPanel(),
            ],
          );
        },
      ),
    );
  }
}

class _TabContent extends StatelessWidget {
  const _TabContent({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 1050;
        return SingleChildScrollView(
          padding: EdgeInsets.all(wide ? 24 : 16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: SizedBox(width: double.infinity, child: child),
            ),
          ),
        );
      },
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.progress,
  });

  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.panel,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 19),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              style: const TextStyle(color: AppColors.muted, fontSize: 11),
            ),
            if (progress case final value?) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: value,
                  minHeight: 5,
                  backgroundColor: AppColors.panelRaised,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({required this.isRunning});

  final bool isRunning;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: AppColors.cyan.withValues(alpha: 0.12),
            border: Border.all(color: AppColors.cyan.withValues(alpha: 0.45)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.smart_toy_outlined, color: AppColors.cyan),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SCORPION',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'ROBOT KONTROL MERKEZİ',
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 10,
                  letterSpacing: 1.4,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: (isRunning ? AppColors.green : AppColors.amber).withValues(
              alpha: 0.1,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: (isRunning ? AppColors.green : AppColors.amber).withValues(
                alpha: 0.35,
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.circle,
                size: 8,
                color: isRunning ? AppColors.green : AppColors.amber,
              ),
              const SizedBox(width: 7),
              Text(
                isRunning ? 'ÇEVRİMİÇİ' : 'BEKLEMEDE',
                style: TextStyle(
                  color: isRunning ? AppColors.green : AppColors.amber,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.7,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
