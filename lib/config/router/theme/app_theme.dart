import 'package:flutter/material.dart';
const colorlist=<Color> [
  Colors.red,
  Colors.purple,
  Colors.blue,
  Colors.yellowAccent,
  Color.fromARGB(255, 200, 100, 20)
];

class AppTheme {



  final int selectColor;
  final bool dark;

  AppTheme({this.dark = false ,this.selectColor = 0});



  ThemeData gettheme() => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: colorlist[selectColor],
    brightness: dark ? Brightness.dark : Brightness.light,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.purple,
    )
    );
}
