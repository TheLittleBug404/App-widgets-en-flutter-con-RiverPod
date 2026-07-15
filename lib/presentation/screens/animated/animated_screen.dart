import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedScreen extends StatefulWidget {
  static String name = 'animated_screen';
  const AnimatedScreen({super.key});

  @override
  State<AnimatedScreen> createState() => _AnimatedScreenState();
}

class _AnimatedScreenState extends State<AnimatedScreen> {
  double horizontal = 100;
  double vertical  = 100;
  double curva  = 30;
  Color color = Colors.indigo;

  void valoresRandom(){
    final random = Random();
    horizontal = random.nextInt(300).toDouble()+10;
    vertical = random.nextInt(300).toDouble()+10;
    curva = random.nextInt(50).toDouble();
    color = Color.fromRGBO(
      random.nextInt(255),
      random.nextInt(255),
      random.nextInt(255),
      0.7,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animated Container'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: valoresRandom,
        child: const Icon(Icons.play_arrow),
      ),
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.elasticInOut,
          width: horizontal < 0 ? 0 : horizontal,
          height: vertical < 0 ? 0 : vertical,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(curva < 0 ? 0 : curva)
          ),
        ),
      ),
    );
  }
}
