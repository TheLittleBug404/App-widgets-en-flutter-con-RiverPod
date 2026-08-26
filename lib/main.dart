import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences_android/shared_preferences_android.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:widgets_app/config/theme/app_theme.dart';
import 'package:widgets_app/config/theme/router/app_router.dart';
import 'package:widgets_app/presentation/providers/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final SharedPreferencesAsyncPlatform prefs = SharedPreferencesAsyncPlatform.instance!;
  const SharedPreferencesAsyncAndroidOptions options = SharedPreferencesAsyncAndroidOptions();
  const String themeKey = 'themeKey';

  final int savedColorIndex = await prefs.getInt(themeKey, options) ?? 0;

  runApp(
    ProviderScope(
      overrides: [
        selectedTheme.overrideWith((ref) => savedColorIndex),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorSeleccionado = ref.watch(selectedTheme);
    return MaterialApp.router(
      title: 'Flutter Widgets',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      theme: AppTheme(selectedColor: colorSeleccionado).getTheme(),
    );
  }
}
