import 'package:flutter/material.dart';
import 'package:widgets_app/presentation/screens/progress/widgets/controller_progress_indicator.dart';
class ProgressView extends StatelessWidget {
  const ProgressView({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        spacing: 20,
        children:[
          const Text('Circular progress indicator'),
          CircularProgressIndicator(strokeWidth: 2,backgroundColor: color.primaryContainer.withValues(alpha: 0.5)),
          const Text('Progress indicator controlado'),
          ControllerProgressIndicator(color: color),
        ],
      ),
    );
  }
}