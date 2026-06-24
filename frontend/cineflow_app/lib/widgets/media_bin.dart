import 'package:flutter/material.dart';

import '../services/media_service.dart';

class MediaBin extends StatelessWidget {
  const MediaBin({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(

      width: 220,

      color: const Color(0xff1E1E1E),

      child: Column(

        children: [

          Container(
            height: 50,

            alignment: Alignment.center,

            child: const Text(

              "Media",

              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Divider(),

          Expanded(

            child: ValueListenableBuilder(

              valueListenable: MediaService.mediaNotifier,

              builder: (context, mediaList, child) {

                return ListView.builder(

                  itemCount: mediaList.length,

                  itemBuilder: (context, index) {

                    final media = mediaList[index];

                    return Card(

                      color: const Color(0xff2B2B2B),

                      child: ListTile(

                        leading: const Icon(
                          Icons.movie,
                          color: Colors.blue,
                        ),

                        title: Text(
                          media.name,
                          overflow: TextOverflow.ellipsis,
                        ),

                        subtitle: Text(
                          "${media.duration.toStringAsFixed(1)} sec",
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}