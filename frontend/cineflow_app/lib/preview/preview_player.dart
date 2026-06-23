import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class PreviewPlayer extends StatefulWidget {
  const PreviewPlayer({super.key});

  @override
  State<PreviewPlayer> createState() => _PreviewPlayerState();
}

class _PreviewPlayerState extends State<PreviewPlayer> {
  VideoPlayerController? controller;

  Future<void> pickVideo() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.video,
    );

    if (result == null) return;

    controller?.removeListener(videoListener);
    controller?.dispose();

    controller = VideoPlayerController.file(
      File(result.files.single.path!),
    );

    await controller!.initialize();

    controller!.addListener(videoListener);

    setState(() {});
  }

  void videoListener() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    controller?.removeListener(videoListener);
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xff222222),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: pickVideo,
            child: const Text("Import Video"),
          ),

          const SizedBox(height: 20),

          if (controller != null)
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: controller!.value.aspectRatio,
                      child: VideoPlayer(controller!),
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        iconSize: 40,
                        icon: Icon(
                          controller!.value.isPlaying
                              ? Icons.pause
                              : Icons.play_arrow,
                        ),
                        onPressed: () {
                          if (controller!.value.isPlaying) {
                            controller!.pause();
                          } else {
                            controller!.play();
                          }
                        },
                      ),
                    ],
                  ),

                  Slider(
                    value: controller!.value.position.inMilliseconds
                        .toDouble()
                        .clamp(
                          0,
                          controller!.value.duration.inMilliseconds.toDouble(),
                        ),

                    min: 0,

                    max: controller!.value.duration.inMilliseconds
                        .toDouble(),

                    onChanged: (value) {
                      controller!.seekTo(
                        Duration(milliseconds: value.toInt()),
                      );
                    },
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          formatDuration(controller!.value.position),
                        ),
                        Text(
                          formatDuration(controller!.value.duration),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
        ],
      ),
    );
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final hours = duration.inHours;
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    if (hours > 0) {
      return "${twoDigits(hours)}:$minutes:$seconds";
    }

    return "$minutes:$seconds";
  }
}