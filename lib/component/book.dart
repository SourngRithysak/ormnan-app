import 'package:flutter/material.dart';

Widget customBook({required String frameColor, required String img}) {
  return SizedBox(
    width: 120,
    height: 188,
    child: Stack(
      children: [
        SizedBox.expand(
          child: Image.asset(
            "assets/images/Book_Frame_$frameColor.png",
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          right: 0,
          top: 3,
          child: Image.network(width: 102, height: 148, img, fit: BoxFit.cover),
        ),
      ],
    ),
  );
}
