import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app/config/theme/app_theme.dart';
import 'package:widgets_app/presentation/providers/theme_provider.dart';

class BodyThemes extends ConsumerWidget {
  const BodyThemes({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listaColores = colorList;

    ref.watch(selectedTheme);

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
                context.pop();
              },
            ),
          ),
        );
      },
    );
  }
}
