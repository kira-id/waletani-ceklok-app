import 'package:flutter/material.dart';
import '../models/rbw.dart';

class ChartTab extends StatelessWidget {
  final Rbw rbw;
  final VoidCallback resetCallback;

  const ChartTab({Key? key, required this.rbw, required this.resetCallback}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: Text('Chart will be displayed here', style: Theme.of(context).textTheme.bodyLarge),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: resetCallback,
            child: Text('Reset Count'),
          ),
        ),
      ],
    );
  }
}
