import 'package:flutter/material.dart';

class TimelineRuler extends StatelessWidget {
  final double zoom;
  final int totalSeconds;

  const TimelineRuler({
    super.key,
    required this.zoom,
    this.totalSeconds = 60,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35,

      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,

        child: Row(
          children: List.generate(
            totalSeconds,

            (index) {
              return Container(
                width: 80 * zoom,

                decoration: BoxDecoration(
                  border: Border(
                    right: BorderSide(
                      color: Colors.grey.shade700,
                    ),
                  ),
                ),

                child: Center(
                  child: Text(
                    "${index}s",

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}