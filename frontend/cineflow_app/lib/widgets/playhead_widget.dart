import 'package:flutter/material.dart';

class PlayheadWidget extends StatelessWidget {
  final double x;
  final double height;

  const PlayheadWidget({
    super.key,
    required this.x,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: x,

      child: Column(
        children: [

          // top handle
          Container(
            width: 14,
            height: 14,

            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
          ),

          // line
          Container(
            width: 2,
            height: height,
            color: Colors.red,
          ),
        ],
      ),
    );
  }
}