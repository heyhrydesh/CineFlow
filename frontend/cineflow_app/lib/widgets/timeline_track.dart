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
        width: 60,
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

            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                IconButton(
                  iconSize: 16,

                  onPressed: onLock,

                  icon: Icon(
                    locked
                        ? Icons.lock
                        : Icons.lock_open,
                  ),
                ),

                IconButton(
                  iconSize: 16,

                  onPressed: onMute,

                  icon: Icon(
                    muted
                        ? Icons.volume_off
                        : Icons.volume_up,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}