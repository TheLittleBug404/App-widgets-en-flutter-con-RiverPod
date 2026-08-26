import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences_android/shared_preferences_android.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:widgets_app/config/theme/app_theme.dart';
import 'package:widgets_app/presentation/providers/theme_provider.dart';

class BodyThemes extends ConsumerWidget {
  const BodyThemes({super.key});
  static final SharedPreferencesAsyncPlatform _prefs = SharedPreferencesAsyncPlatform.instance!;
  static final SharedPreferencesAsyncAndroidOptions options = const SharedPreferencesAsyncAndroidOptions();
  static const String _themeKey = 'themeKey';

  Future<void> saveTheme(int index) async {
    try {
      await _prefs.setInt(
        _themeKey, 
        index, 
        options
      );
      log("Valor guardado en preferences: $index");
    } catch (e) {
      log("Error al guardar tema: $e");
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listaColores = colorList;

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: listaColores.length,
      itemBuilder: (context, index) {
        final color = listaColores[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Material(
            color: color,
            borderRadius: BorderRadius.circular(10),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              leading: const Icon(
                Icons.palette_outlined,
                color: Colors.white,
              ),
              title: const Text(
                'Cambiar tema',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: Colors.white,
              ),
              onTap: () {
                ref.read(selectedTheme.notifier).update((state) => index);
                saveTheme(index);
                context.pop();
              },
            ),
          ),
        );
      },
    );
  }
}
