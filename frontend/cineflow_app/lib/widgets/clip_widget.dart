import 'package:flutter/material.dart';
import '../models/clip_model.dart';

class ClipWidget extends StatelessWidget {
  final ClipModel clip;
  final bool selected;
  final double zoom;
  final VoidCallback onTap;
  final Function(DragUpdateDetails) onMove;
  final Function(DragUpdateDetails) onLeftResize;
  final Function(DragUpdateDetails) onRightResize;

  const ClipWidget({
    super.key,
    required this.clip,
    required this.selected,
    required this.zoom,
    required this.onTap,
    required this.onMove,
    required this.onLeftResize,
    required this.onRightResize,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      onHorizontalDragUpdate: onMove,

      child: Row(
        children: [
          GestureDetector(
            onHorizontalDragUpdate: onLeftResize,

            child: Container(
              width: 8,
              height: 60,
              color: Colors.white,
            ),
          ),

          Container(
            width: clip.width * zoom,
            height: 60,

            alignment: Alignment.center,

            decoration: BoxDecoration(
              color: selected ? Colors.orange : Colors.blue,
              borderRadius: BorderRadius.circular(8),
            ),

            child: Text(
              clip.title,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          GestureDetector(
            onHorizontalDragUpdate: onRightResize,

            child: Container(
              width: 8,
              height: 60,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}