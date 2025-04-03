import 'package:flutter/material.dart';
import '../models/camera.dart';

class CameraListItem extends StatelessWidget {
  final Camera camera;
  final VoidCallback onChartPressed;

  const CameraListItem({Key? key, required this.camera, required this.onChartPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: ListTile(
        leading: Container(
          width: 60,
          height: 60,
          color: Colors.grey[300],
          child: camera.connected
              ? Icon(Icons.videocam, color: Theme.of(context).colorScheme.primary)
              : Icon(Icons.videocam_off, color: Colors.red),
        ),
        title: Text(camera.name, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text('Total: ${camera.totalCount} | In: ${camera.inCount} | Out: ${camera.outCount}'),
        trailing: IconButton(icon: Icon(Icons.show_chart), onPressed: onChartPressed),
      ),
    );
  }
}
