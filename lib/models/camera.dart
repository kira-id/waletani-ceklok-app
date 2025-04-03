class Camera {
  final String id;
  String name;
  int totalCount;
  int inCount;
  int outCount;
  bool connected; // determined by wifi check

  Camera({
    required this.id,
    required this.name,
    this.totalCount = 0,
    this.inCount = 0,
    this.outCount = 0,
    this.connected = false,
  });
}
