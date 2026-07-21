import 'package:flutter/material.dart';
import 'package:widgets_app/presentation/screens/ui_controls/widgets/ui_controls_view.dart';
class UiControlsScreen extends StatelessWidget {
  static String name = 'uicontrols_screen';
  const UiControlsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UI controls'),
      ),
      body: UiControlsView(),
    );
  }
}