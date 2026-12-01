class SnapshotModel {
  const SnapshotModel({
    required this.imagePath,
    required this.timestamp,
    required this.x,
    required this.y,
  });

  final String imagePath;
  final DateTime timestamp;
  final double x;
  final double y;
}

class MockDatabase {
  MockDatabase._();

  static final MockDatabase instance = MockDatabase._();

  final List<SnapshotModel> _snapshots = [];

  List<SnapshotModel> get snapshots => List.unmodifiable(_snapshots);

  void addSnapshot(SnapshotModel snapshot) {
    _snapshots.add(snapshot);
  }
}
