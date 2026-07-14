import 'package:flutter/cupertino.dart';

class TapInfo {
  TapInfo({
    required this.label,
    required this.backgroundImage,
    required this.content,
    required this.iconPath,
  });

  final String iconPath;
  final String label;
  final String backgroundImage;
  final Widget content;
}
