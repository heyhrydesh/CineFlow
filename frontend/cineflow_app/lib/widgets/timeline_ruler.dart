import 'package:flutter/material.dart';

class TimelineRuler extends StatelessWidget {
  final double zoom;

  final Function(double)? onTap;

  const TimelineRuler({
    super.key,
    required this.zoom,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        if (onTap != null) {
          onTap!(details.localPosition.dx);
        }
      },

      child: Container(
        height: 35,
        color: Colors.grey[900],

        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,

          physics: const NeverScrollableScrollPhysics(),

          child: Row(
            children: List.generate(
              120,
              (index) => SizedBox(
                width: 80 * zoom,

                child: Center(
                  child: Text(
                    "${index}s",
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}