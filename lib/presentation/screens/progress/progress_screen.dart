import 'package:flutter/material.dart';
import 'package:widgets_app/presentation/screens/progress/widgets/progress_view.dart';
class ProgressScreen extends StatelessWidget {
  static String name = 'progress_screen';
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress Indicator'),
      ),
      body: ProgressView(),
    );
  }
}