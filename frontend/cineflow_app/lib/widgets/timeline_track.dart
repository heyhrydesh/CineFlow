import 'package:flutter/material.dart';

class TimelineTrack extends StatelessWidget {
  final String title;

  final double top;

  final bool locked;

  final bool muted;

  final VoidCallback onLock;

  final VoidCallback onMute;

  const TimelineTrack({
    super.key,
    required this.title,
    required this.top,
    required this.locked,
    required this.muted,
    required this.onLock,
    required this.onMute,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: 0,

      child: Container(
        width: 70,
        height: 60,
        color: Colors.black,

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(
              title,

              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 4,
            ),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,

              children: [
                GestureDetector(
                  onTap: onLock,

                  child: Icon(
                    locked
                        ? Icons.lock
                        : Icons.lock_open,

                    size: 16,
                  ),
                ),

                GestureDetector(
                  onTap: onMute,

                  child: Icon(
                    muted
                        ? Icons.volume_off
                        : Icons.volume_up,

                    size: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}