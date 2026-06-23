import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  Widget buildIcon(IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Icon(
        icon,
        color: Colors.white,
        size: 22,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      color: Colors.black,
      child: Column(
        children: [
          const SizedBox(height: 20),

          buildIcon(Icons.folder_open),
          buildIcon(Icons.music_note),
          buildIcon(Icons.auto_fix_high),
          buildIcon(Icons.text_fields),
        ],
      ),
    );
  }
}