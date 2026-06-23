import 'package:flutter/material.dart';
import '../models/clip_model.dart';
import '../models/track_model.dart';
import '../widgets/clip_widget.dart';
import '../widgets/playhead_widget.dart';
import '../widgets/timeline_ruler.dart';
import '../widgets/timeline_track.dart';

class TimelineView extends StatefulWidget {
  const TimelineView({super.key});

  @override
  State<TimelineView> createState() => _TimelineViewState();
}

class _TimelineViewState extends State<TimelineView> {

  double zoom = 1;

  double playheadX = 200;

  int selectedIndex = -1;

  List<TrackModel> tracks = [

    TrackModel(name: "V1"),

    TrackModel(name: "V2"),

    TrackModel(name: "A1"),

  ];

  List<ClipModel> clips = [

    ClipModel(
      left: 100,
      width: 300,
      top: 20,
      title: "Video 1",
      track: 0,
    ),

    ClipModel(
      left: 500,
      width: 200,
      top: 100,
      title: "Video 2",
      track: 1,
    ),

    ClipModel(
      left: 150,
      width: 280,
      top: 180,
      title: "Audio 1",
      track: 2,
    ),
  ];

  @override
  Widget build(BuildContext context) {

    return Container(

      color: const Color(0xff2A2A2A),

      child: Column(

        children: [

          Container(
            height: 50,
            color: Colors.black,

            child: Row(

              children: [

                const SizedBox(width: 20),

                const Text("Zoom"),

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
            ),
          ),

          TimelineRuler(
            zoom: zoom,
          ),

          Expanded(

            child: SingleChildScrollView(

              scrollDirection: Axis.horizontal,

              child: GestureDetector(

                onHorizontalDragUpdate: (details) {

                  setState(() {

                    playheadX += details.delta.dx;

                    if (playheadX < 0) {
                      playheadX = 0;
                    }
                  });
                },

                child: Stack(

                  children: [

                    Container(
                      width: 5000 * zoom,
                      height: 300,
                      color: const Color(0xff333333),
                    ),

                    PlayheadWidget(
                      x: playheadX,
                      height: 300,
                    ),

                    ...List.generate(

                      clips.length,

                          (index) {

                        ClipModel clip = clips[index];

                        return Positioned(

                          left: clip.left * zoom,
                          top: clip.top,

                          child: ClipWidget(

                            clip: clip,

                            zoom: zoom,

                            selected: selectedIndex == index,

                            onTap: () {

                              setState(() {

                                selectedIndex = index;
                              });
                            },

                            onMove: (details) {

                              if (tracks[clip.track].locked) return;

                              setState(() {

                                clip.left += details.delta.dx / zoom;
                              });
                            },

                            onLeftResize: (details) {

                              if (tracks[clip.track].locked) return;

                              setState(() {

                                clip.left += details.delta.dx / zoom;

                                clip.width -= details.delta.dx / zoom;

                                if (clip.width < 80) {

                                  clip.width = 80;
                                }
                              });
                            },

                            onRightResize: (details) {

                              if (tracks[clip.track].locked) return;

                              setState(() {

                                clip.width += details.delta.dx / zoom;

                                if (clip.width < 80) {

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

                      locked: tracks[0].locked,

                      muted: tracks[0].muted,

                      onLock: () {

                        setState(() {

                          tracks[0].locked = !tracks[0].locked;
                        });
                      },

                      onMute: () {

                        setState(() {

                          tracks[0].muted = !tracks[0].muted;
                        });
                      },
                    ),

                    TimelineTrack(

                      title: "V2",

                      top: 100,

                      locked: tracks[1].locked,

                      muted: tracks[1].muted,

                      onLock: () {

                        setState(() {

                          tracks[1].locked = !tracks[1].locked;
                        });
                      },

                      onMute: () {

                        setState(() {

                          tracks[1].muted = !tracks[1].muted;
                        });
                      },
                    ),

                    TimelineTrack(

                      title: "A1",

                      top: 180,

                      locked: tracks[2].locked,

                      muted: tracks[2].muted,

                      onLock: () {

                        setState(() {

                          tracks[2].locked = !tracks[2].locked;
                        });
                      },

                      onMute: () {

                        setState(() {

                          tracks[2].muted = !tracks[2].muted;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}