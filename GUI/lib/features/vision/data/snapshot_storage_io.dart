import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

Future<String> saveSnapshotImage(Uint8List bytes, String fileName) async {
  final documentsDirectory = await getApplicationDocumentsDirectory();
  final snapshotsDirectory = Directory(
    '${documentsDirectory.path}${Platform.pathSeparator}snapshots',
  );
  await snapshotsDirectory.create(recursive: true);

  final imageFile = File(
    '${snapshotsDirectory.path}${Platform.pathSeparator}$fileName',
  );
  await imageFile.writeAsBytes(bytes, flush: true);
  return imageFile.path;
}
