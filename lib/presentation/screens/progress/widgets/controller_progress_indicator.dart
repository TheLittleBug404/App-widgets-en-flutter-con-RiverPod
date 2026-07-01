import 'package:flutter/material.dart';

class ControllerProgressIndicator extends StatelessWidget {
  final ColorScheme color;
  const ControllerProgressIndicator({
    super.key,
    required this.color
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<double>(
      stream: Stream.periodic(const Duration(milliseconds: 300),
      (value) { return (value*2)/100; }
      ).takeWhile((value) => value<100),
      builder: (context, snapshot) {
        final progressValue = snapshot.data ?? 0;
        return Padding(
          padding: const EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 20,
            children: [
              CircularProgressIndicator(
                value: progressValue,
                strokeWidth: 2,
                backgroundColor: color.primaryContainer.withValues(alpha: 0.3),
              ),
              Expanded(
                child: LinearProgressIndicator(
                  value: progressValue,
                )
              ),
            ],
          ),
        );
      }
    );
  }
}
