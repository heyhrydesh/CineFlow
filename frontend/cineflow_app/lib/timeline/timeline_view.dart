import 'package:flutter/material.dart';

import '../models/track_model.dart';

import '../services/editor_service.dart';
import '../services/history_service.dart';
import '../services/playback_service.dart';
import '../services/timeline_service.dart';
import '../services/video_controller_service.dart';

import '../utils/timecode_util.dart';

import '../widgets/clip_widget.dart';
import '../widgets/playhead_widget.dart';
import '../widgets/timeline_ruler.dart';
import '../widgets/timeline_track.dart';

class TimelineView extends StatefulWidget {
  const TimelineView({super.key});

  @override
  State<TimelineView> createState() =>
      _TimelineViewState();
}

class _TimelineViewState extends State<TimelineView> {

  double zoom = 1;

  int selectedIndex = -1;

  final ScrollController horizontalController =
      ScrollController();

  List<TrackModel> tracks = [

    TrackModel(name: "V1"),

    TrackModel(name: "V2"),

    TrackModel(name: "A1"),
  ];

  void splitClip() {

    HistoryService.saveState(
        TimelineService.clipsNotifier.value);

    int index =
        EditorService.selectedClipIndex;

    if (index == -1) return;

    var clips =
        TimelineService.clipsNotifier.value;

    var clip = clips[index];

    double playheadX =
        PlaybackService.currentPosition.value *
            80;

    if (playheadX <= clip.left ||
        playheadX >= clip.left + clip.width) {
      return;
    }

    double firstWidth =
        playheadX - clip.left;

    double secondWidth =
        clip.width - firstWidth;

    clip.width = firstWidth;

    clips.insert(

      index + 1,

      clip.copyWith(

        left: playheadX,

        width: secondWidth,

        title: "${clip.title} Part2",
      ),
    );

    TimelineService.update();

    setState(() {});
  }

  void deleteClip() {

    HistoryService.saveState(
        TimelineService.clipsNotifier.value);

    int index =
        EditorService.selectedClipIndex;

    if (index == -1) return;

    var clips =
        TimelineService.clipsNotifier.value;

    if (index >= clips.length) return;

    double deletedWidth =
        clips[index].width;

    double deletedLeft =
        clips[index].left;

    clips.removeAt(index);

    for (var clip in clips) {

      if (clip.left > deletedLeft) {

        clip.left -= deletedWidth;
      }
    }

    TimelineService.update();

    EditorService.selectedClipIndex = -1;

    selectedIndex = -1;

    setState(() {});
  }

  void undo() {

    if (HistoryService.undoStack.isEmpty) {
      return;
    }

    HistoryService.redoStack.add(

      TimelineService.clipsNotifier.value

          .map(
            (e) => e.copyWith(),
      )

          .toList(),
    );

    TimelineService.clipsNotifier.value =

        HistoryService.undoStack.removeLast();

    setState(() {});
  }

  void redo() {

    if (HistoryService.redoStack.isEmpty) {
      return;
    }

    HistoryService.undoStack.add(

      TimelineService.clipsNotifier.value

          .map(
            (e) => e.copyWith(),
      )

          .toList(),
    );

    TimelineService.clipsNotifier.value =

        HistoryService.redoStack.removeLast();

    setState(() {});
  }

  @override
  void dispose() {

    horizontalController.dispose();

    super.dispose();
  }
    @override
  Widget build(BuildContext context) {

    return Container(

      color: const Color(0xff2A2A2A),

      child: Column(

        children: [

          Container(

            height: 50,

            color: Colors.black,

            child: ValueListenableBuilder(

              valueListenable:
                  PlaybackService.currentPosition,

              builder: (_, position, __) {

                return Row(

                  children: [

                    const SizedBox(width: 20),

                    Text(

                      TimecodeUtil.format(position),

                      style: const TextStyle(

                        fontSize: 16,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    IconButton(
                      onPressed: undo,
                      icon: const Icon(
                        Icons.undo,
                      ),
                    ),

                    IconButton(
                      onPressed: redo,
                      icon: const Icon(
                        Icons.redo,
                      ),
                    ),

                    IconButton(
                      onPressed: splitClip,
                      icon: const Icon(
                        Icons.content_cut,
                      ),
                    ),

                    IconButton(
                      onPressed: deleteClip,
                      icon: const Icon(
                        Icons.delete,
                      ),
                    ),

                    const SizedBox(width: 20),

                    const Text(
                      "Zoom",
                    ),

                    Expanded(

                      child: Slider(

                        value: zoom,

                        min: .5,

                        max: 3,

                        onChanged: (value) {

                          setState(() {

                            zoom = value;
                          });
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          TimelineRuler(

            zoom: zoom,

            onTap: (dx) async {

              double position =
                  dx / (80 * zoom);

              PlaybackService.seek(position);

              await VideoControllerService
                  .controller
                  ?.seekTo(

                Duration(

                  milliseconds:
                      (position * 1000)
                          .toInt(),
                ),
              );
            },
          ),

          Expanded(

            child: ValueListenableBuilder(

              valueListenable:
                  TimelineService.clipsNotifier,

              builder: (context, clips, child) {

                return ValueListenableBuilder(

                  valueListenable:
                      PlaybackService.currentPosition,

                  builder: (_, position, __) {

                    double playheadX =
                        position * 80 * zoom;

                    WidgetsBinding.instance
                        .addPostFrameCallback((_) {

                      if (!horizontalController
                          .hasClients) {
                        return;
                      }

                      double screenWidth =
                          horizontalController
                              .position
                              .viewportDimension;

                      double currentOffset =
                          horizontalController
                              .offset;

                      if (playheadX >
                          currentOffset +
                              screenWidth * .8) {

                        horizontalController
                            .animateTo(

                          playheadX -
                              screenWidth * .5,

                          duration:
                              const Duration(
                            milliseconds: 200,
                          ),

                          curve: Curves.linear,
                        );
                      }
                    });

                    return SingleChildScrollView(

                      controller:
                          horizontalController,

                      scrollDirection:
                          Axis.horizontal,

                      child: Stack(

                        children: [

                          Container(

                            width: 5000 * zoom,

                            height: 300,

                            color:
                                const Color(
                              0xff333333,
                            ),
                          ),

                          PlayheadWidget(

                            x: playheadX,

                            height: 300,

                            onDrag: (dx) async {

                              double newPosition =

                                  PlaybackService
                                          .currentPosition
                                          .value +

                                      dx /
                                          (80 * zoom);

                              if (newPosition < 0) {

                                newPosition = 0;
                              }

                              PlaybackService.seek(
                                  newPosition);

                              await VideoControllerService
                                  .controller
                                  ?.seekTo(

                                Duration(

                                  milliseconds:
                                      (newPosition *
                                              1000)
                                          .toInt(),
                                ),
                              );
                            },
                          ),
                                                    ...List.generate(

                            clips.length,

                            (index) {

                              final clip = clips[index];

                              return Positioned(

                                left: clip.left * zoom,

                                top: clip.top,

                                child: ClipWidget(

                                  clip: clip,

                                  zoom: zoom,

                                  selected:

                                      EditorService
                                          .selectedClips
                                          .contains(index),

                                  onTap: () {

                                    setState(() {

                                      if (EditorService
                                          .selectedClips
                                          .contains(index)) {

                                        EditorService
                                            .selectedClips
                                            .remove(index);

                                      } else {

                                        EditorService
                                            .selectedClips
                                            .add(index);
                                      }

                                      selectedIndex =
                                          index;

                                      EditorService
                                              .selectedClipIndex =
                                          index;
                                    });

                                    double targetOffset =

                                        clip.left *
                                                zoom -
                                            500;

                                    if (targetOffset < 0) {

                                      targetOffset = 0;
                                    }

                                    if (horizontalController
                                        .hasClients) {

                                      horizontalController
                                          .animateTo(

                                        targetOffset,

                                        duration:
                                            const Duration(
                                          milliseconds:
                                              300,
                                        ),

                                        curve:
                                            Curves.easeInOut,
                                      );
                                    }
                                  },

                                  onMove: (details) {

                                    if (tracks[
                                            clip.track]
                                        .locked) {
                                      return;
                                    }

                                    HistoryService
                                        .saveState(
                                      TimelineService
                                          .clipsNotifier
                                          .value,
                                    );

                                    double dx =
                                        details.delta.dx /
                                            zoom;

                                    for (int i
                                        in EditorService
                                            .selectedClips) {

                                      clips[i].left += dx;
                                    }

                                    double playheadPosition =

                                        PlaybackService
                                                .currentPosition
                                                .value *
                                            80;

                                    if ((clip.left -
                                                playheadPosition)
                                            .abs() <
                                        15) {

                                      clip.left =
                                          playheadPosition;
                                    }

                                    for (int i = 0;
                                        i < clips.length;
                                        i++) {

                                      if (i == index) {
                                        continue;
                                      }

                                      var other =
                                          clips[i];

                                      double distance =

                                          (clip.left -
                                                  (other.left +
                                                      other.width))
                                              .abs();

                                      if (distance < 15) {

                                        clip.left =
                                            other.left +
                                                other.width;
                                      }
                                    }

                                    setState(() {});
                                  },

                                  onLeftResize:
                                      (details) {

                                    if (tracks[
                                            clip.track]
                                        .locked) {
                                      return;
                                    }

                                    setState(() {

                                      clip.left +=
                                          details.delta.dx /
                                              zoom;

                                      clip.width -=
                                          details.delta.dx /
                                              zoom;

                                      if (clip.width <
                                          80) {

                                        clip.width = 80;
                                      }
                                    });
                                  },

                                  onRightResize:
                                      (details) {

                                    if (tracks[
                                            clip.track]
                                        .locked) {
                                      return;
                                    }

                                    setState(() {

                                      clip.width +=
                                          details.delta.dx /
                                              zoom;

                                      if (clip.width <
                                          80) {

                                        clip.width = 80;
                                      }
                                    });
                                  },
                                ),
                              );
                            },
                          ),

                          TimelineTrack(

                            title: "V1",

                            top: 20,

                            locked:
                                tracks[0].locked,

                            muted:
                                tracks[0].muted,

                            onLock: () {

                              setState(() {

                                tracks[0].locked =
                                    !tracks[0].locked;
                              });
                            },

                            onMute: () {

                              setState(() {

                                tracks[0].muted =
                                    !tracks[0].muted;
                              });
                            },
                          ),

                          TimelineTrack(

                            title: "V2",

                            top: 100,

                            locked:
                                tracks[1].locked,

                            muted:
                                tracks[1].muted,

                            onLock: () {

                              setState(() {

                                tracks[1].locked =
                                    !tracks[1].locked;
                              });
                            },

                            onMute: () {

                              setState(() {

                                tracks[1].muted =
                                    !tracks[1].muted;
                              });
                            },
                          ),

                          TimelineTrack(

                            title: "A1",

                            top: 180,

                            locked:
                                tracks[2].locked,

                            muted:
                                tracks[2].muted,

                            onLock: () {

                              setState(() {

                                tracks[2].locked =
                                    !tracks[2].locked;
                              });
                            },

                            onMute: () {

                              setState(() {

                                tracks[2].muted =
                                    !tracks[2].muted;
                              });
                            },
                          ),
                        ],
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