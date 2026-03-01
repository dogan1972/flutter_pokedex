import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Constants {
  Constants._();
  static const String pokemonImageUrl = "images/pokeball.png";
  static const String title = "Pokedex";
  static TextStyle getTitleTextStyle() {
    return TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: _calculateFontSize(20),
    );
  }

  static TextStyle getPokemonNameTextStyle() {
    return TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: _calculateFontSize(14),
    );
  }

  static TextStyle getTypeChipTextStyle() {
    return const TextStyle(color: Colors.white, fontSize: 15);
  }

  static double _calculateFontSize(int size) {
    if (ScreenUtil().orientation == Orientation.portrait) {
      return (size * 1.6).sp;
    } else {
      return size.sp;
    }
  }

  static TextStyle? getPokeInfoTextStyle() {
    return TextStyle(fontSize: _calculateFontSize(10), color: Colors.black);
  }

  static TextStyle? getPokeInfoLabelTextStyle() {
    return TextStyle(fontSize: _calculateFontSize(10), color: Colors.blue);
  }
}
