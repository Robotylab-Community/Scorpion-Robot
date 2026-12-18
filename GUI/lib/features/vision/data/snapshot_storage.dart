import 'dart:typed_data';

import 'snapshot_storage_io.dart'
    if (dart.library.html) 'snapshot_storage_web.dart' as platform;

Future<String> saveSnapshotImage(Uint8List bytes, String fileName) {
  return platform.saveSnapshotImage(bytes, fileName);
}
