import 'package:flutter/material.dart';
import '../models/rbw.dart';

class RbwGridItem extends StatelessWidget {
  final Rbw rbw;
  final VoidCallback onTap;

  const RbwGridItem({Key? key, required this.rbw, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Center(
          child: Text(
            rbw.name,
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
