// ignore_for_file: must_be_immutable, file_names, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';

class BoldText extends StatelessWidget {
  double size;
  final String font;
  final String text;
  final Color? color;
  final TextAlign? align;
  TextOverflow textOverflow;

  BoldText({
    super.key,
    this.size = 20,
    this.align,
    this.textOverflow = TextOverflow.ellipsis,
    this.font = "font30",
    this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      overflow: textOverflow,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: size,
        color: color,
        fontFamily: font,
      ),
    );
  }
}
