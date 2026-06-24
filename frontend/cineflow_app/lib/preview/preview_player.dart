import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../models/clip_model.dart';
import '../models/media_model.dart';
import '../services/media_service.dart';
import '../services/playback_service.dart';
import '../services/timeline_service.dart';
import '../services/video_controller_service.dart';

class PreviewPlayer extends StatefulWidget {
  const PreviewPlayer({super.key});

  @override
  State<PreviewPlayer> createState() => _PreviewPlayerState();
}

class _PreviewPlayerState extends State<PreviewPlayer> {
  VideoPlayerController? controller;

  Timer? timer;

  Future<void> pickVideo() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.video,
    );

    if (result == null) return;

    controller?.dispose();

    controller = VideoPlayerController.file(
      File(result.files.single.path!),
    );

    await controller!.initialize();

    VideoControllerService.controller = controller;

    final duration =
        controller!.value.duration.inSeconds.toDouble();

    MediaService.addMedia(
      MediaModel(
        path: result.files.single.path!,
        name: result.files.single.name,
        duration: duration,
      ),
    );

    TimelineService.addClip(
      ClipModel(
        left:
            TimelineService.clipsNotifier.value.length *
                350,
        width: duration * 15,
        top: 20,
        title: result.files.single.name,
        track: 0,
        filePath: result.files.single.path!,
      ),
    );

    setState(() {});
  }

  void playPause() {
    if (controller == null) return;

    if (controller!.value.isPlaying) {
      controller!.pause();

      PlaybackService.isPlaying.value = false;

      timer?.cancel();
    } else {
      controller!.play();

      PlaybackService.isPlaying.value = true;

      timer = Timer.periodic(
        const Duration(milliseconds: 50),
        (_) {
          PlaybackService.currentPosition.value =
              controller!.value.position.inMilliseconds /
                  1000;
        },
      );
    }

    setState(() {});
  }

  @override
  void dispose() {
    timer?.cancel();

    controller?.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xff222222),

      child: Column(
        children: [
          ElevatedButton(
            onPressed: pickVideo,
            child: const Text("Import Video"),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: playPause,

            child: ValueListenableBuilder(
              valueListenable:
                  PlaybackService.isPlaying,

              builder: (_, playing, __) {
                return Text(
                  playing
                      ? "Pause"
                      : "Play",
                );
              },
            ),
          ),

          if (controller != null)
            Expanded(
              child: AspectRatio(
                aspectRatio:
                    controller!.value.aspectRatio,

                child: VideoPlayer(
                  controller!,
                ),
              ),
            ),
        ],
      ),
    );
  }
}