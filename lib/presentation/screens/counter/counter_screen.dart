import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/presentation/providers/counter_provider.dart';
import 'package:widgets_app/presentation/providers/theme_provider.dart';

class CounterScreen extends ConsumerWidget {
  static String name = "counter_screen";
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    TextTheme styleText = Theme.of(context).textTheme;
    final int contador = ref.watch(counterProvider);
    final bool isDarlMode = ref.watch(isDarkModeProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter RiverPod'),
        actions: [
          IconButton(
            onPressed: (){
              ref.read(isDarkModeProvider.notifier).update((state) => state = !state);
            }, 
            icon: isDarlMode
              ? Icon(Icons.dark_mode_outlined)
              : Icon(Icons.light_mode_outlined)
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Valor', style: styleText.titleLarge),
            Text(
              contador.toString(), 
              style: TextStyle(
                fontSize: 140,
                fontWeight: FontWeight.w100
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          log("presionaste el boton add");
          //necesitamos leer el valor del counter provider y hacer un cambio en su estado
          //ref.read(counterProvider.notifier).state++;
          ref.read(counterProvider.notifier).update((state) => state + 1);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
