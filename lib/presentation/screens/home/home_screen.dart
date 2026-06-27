import 'package:flutter/material.dart';
import 'package:widgets_app/presentation/screens/home/home_view.dart';
class HomeScreen extends StatelessWidget {
  static String name = 'home_screen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widgets + flutter'),
        centerTitle: false,
      ),
      body: HomeView(),
    );
  }
}