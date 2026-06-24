import 'package:flutter/material.dart';

import '../preview/preview_player.dart';
import '../timeline/timeline_view.dart';
import '../widgets/media_bin.dart';
import '../widgets/sidebar.dart';

class EditorScreen extends StatelessWidget {
  const EditorScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Row(

        children: [

          const Sidebar(),

          const MediaBin(),

          Expanded(

            child: Column(

              children: [

                const Expanded(
                  flex: 3,
                  child: PreviewPlayer(),
                ),

                Expanded(
                  flex: 2,

                  child: Container(

                    color: const Color(0xff2A2A2A),

                    child: const TimelineView(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}