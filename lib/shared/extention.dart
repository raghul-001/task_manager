import 'package:flutter/material.dart';

class ScreenSize {
  static late double width;
  static late double height;

  static void init(BuildContext context) {
    final size = MediaQuery.of(context).size;
    width = size.width;
    height = size.height;
  }
}

extension ScreenResolutions on BuildContext {
  double get screenHeight => MediaQuery.of(this).size.height;
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenstatusbar => MediaQuery.of(this).padding.top;
}

extension FontExtension on num {
  double get font {
    const double originalWidth = 1280;
    const double originalHeight = 632;

    double scaleWidth = ScreenSize.width / originalWidth;
    double scaleHeight = ScreenSize.height / originalHeight;

    double scale = scaleWidth < scaleHeight ? scaleWidth : scaleHeight;

    return toDouble() * scale;
  }

  double get height {
    const double originalHeight = 632;
    return toDouble() * (ScreenSize.height / originalHeight);
  }

  double get width {
    const double originalWidth = 1280;
    return toDouble() * (ScreenSize.width / originalWidth);
  }
}
