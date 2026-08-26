import 'package:flutter/material.dart';
import 'package:widgets_app/presentation/screens/themes/widgets/body_themes.dart';

class ThemesScreen extends StatelessWidget {
  static String name = 'themes_screen';
  const ThemesScreen({super.key});

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Themes Screen'),
      ),
      body: BodyThemes(),
    );
  }
}