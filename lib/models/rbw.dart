import 'camera.dart';

class Rbw {
  final String id;
  String name;
  List<Camera> cameras;
  int totalCount;
  int inCount;
  int outCount;

  Rbw({
    required this.id,
    required this.name,
    this.cameras = const [],
    this.totalCount = 0,
    this.inCount = 0,
    this.outCount = 0,
  });

  // Update counts by summing counts from each camera
  void updateCounts() {
    totalCount = cameras.fold(0, (sum, cam) => sum + cam.totalCount);
    inCount = cameras.fold(0, (sum, cam) => sum + cam.inCount);
    outCount = cameras.fold(0, (sum, cam) => sum + cam.outCount);
  }
}
