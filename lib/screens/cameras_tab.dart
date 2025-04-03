import 'package:flutter/material.dart';
import '../models/rbw.dart';
import '../widgets/camera_list_item.dart';
import '../models/camera.dart';

class CamerasTab extends StatelessWidget {
  final Rbw rbw;

  const CamerasTab({Key? key, required this.rbw}) : super(key: key);

  void _showCameraChart(BuildContext context, Camera camera) {
    Navigator.pushNamed(context, '/cameraChart', arguments: {
      'camera': camera,
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: rbw.cameras.length,
      itemBuilder: (context, index) {
        final camera = rbw.cameras[index];
        return CameraListItem(
          camera: camera,
          onChartPressed: () => _showCameraChart(context, camera),
        );
      },
    );
  }
}
