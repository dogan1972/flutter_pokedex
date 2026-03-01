import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UIHelper {
  UIHelper._();
  static double getAppTitleWidgetHeight() {
    return ScreenUtil().orientation == Orientation.portrait ? 0.2.sh : 0.2.sw;
  }

  static EdgeInsets getDefaultPadding() {
    if (ScreenUtil().orientation == Orientation.portrait) {
      return EdgeInsets.all(6.h);
    } else {
      return EdgeInsets.all(4.h);
    }
  }

  static double calculatePokeImageImgAndBallSize() {
    if (ScreenUtil().orientation == Orientation.portrait) {
      return 0.2.sw;
    } else {
      return 0.25.sh;
    }
  }

  static final Map<String, Color> _typeColorMap = {
    "Grass": Colors.red,
    "Fire": Colors.blue,
    "Water": Colors.green,
    "Electric": Colors.amber,
    "Rock": Colors.cyan,
    "Ground": Colors.orange,
    "Bug": Colors.indigo,
    "Psychic": Colors.lime,
    "Fighting": Colors.purple,
    "Ghost": Colors.teal,
    "Normal": Colors.yellow,
    "Poison": Colors.green,
  };

  static Color getColorFromType(String type) {
    if (_typeColorMap.containsKey(type)) {
      return _typeColorMap[type] ?? Colors.pink.shade300;
    } else {
      return Colors.pink.shade300;
    }
  }
}
