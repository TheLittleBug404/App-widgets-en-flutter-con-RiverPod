import 'package:flutter/material.dart';

const List<Color> colorList = <Color>[
  Colors.red,
  Colors.orangeAccent,
  Colors.blueGrey,
  Colors.lime,
  Colors.teal,
  Colors.lightBlueAccent,
  Colors.blueAccent,
];
class AppTheme {
  final int selectedColor;
  AppTheme({
    this.selectedColor = 0,
  }):assert (selectedColor >= 0, 'Color seleccionado en tema menor a cero'),
     assert(selectedColor < colorList.length, 'Color seleccionado es mayor a la lista de colores ${colorList.length - 1}');

  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    colorSchemeSeed : colorList[selectedColor],
    //esta propiedad sera para todos nuestros appBar
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: colorList[selectedColor],
      foregroundColor: Colors.white,
    ) 
  );
}