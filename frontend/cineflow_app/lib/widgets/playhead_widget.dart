import 'package:flutter/material.dart';

class PlayheadWidget extends StatelessWidget {

  final double x;

  final double height;

  final Function(double)? onDrag;

  const PlayheadWidget({
    super.key,
    required this.x,
    required this.height,
    this.onDrag,
  });

  @override
  Widget build(BuildContext context) {

    return Positioned(

      left: x,

      child: GestureDetector(

        onHorizontalDragUpdate: (details) {

          if (onDrag != null) {

            onDrag!(details.delta.dx);
          }
        },

        child: Column(

          children: [

            Container(
              width: 14,
              height: 14,

              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),

            Container(
              width: 2,
              height: height,
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}