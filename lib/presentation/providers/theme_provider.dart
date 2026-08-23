//creamos un estado para manejar un booleano isDarkMode

import 'package:flutter_riverpod/legacy.dart';

final isDarkModeProvider = StateProvider<bool>((ref) => false);

final selectedTheme = StateProvider<int>((ref) => 0);