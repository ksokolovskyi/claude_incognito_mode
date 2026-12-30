import 'package:flutter/material.dart';

abstract final class AppTextStyles {
  static const serifFontFamily = 'Source Serif 4';
  static const sansFontFamily = 'Work Sans';

  static const greeting = TextStyle(
    fontFamily: serifFontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 27.5,
    height: 32 / 27.5,
    letterSpacing: -0.5,
    wordSpacing: -1.5,
  );

  static const title = TextStyle(
    fontFamily: sansFontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 19,
    height: 22 / 19,
    letterSpacing: -0.25,
  );

  static const body = TextStyle(
    fontFamily: sansFontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 22 / 16,
    letterSpacing: -0.5,
  );

  static const placeholder = TextStyle(
    fontFamily: sansFontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 18,
    height: 24 / 18,
    letterSpacing: 0,
  );

  static const link = TextStyle(
    fontFamily: sansFontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 18 / 14,
    letterSpacing: -0.45,
  );
}
