import 'package:flutter/material.dart';

class PlaybackService {

  static ValueNotifier<double> currentPosition =
      ValueNotifier(0);

  static ValueNotifier<bool> isPlaying =
      ValueNotifier(false);

  static void seek(double seconds) {

    currentPosition.value = seconds;
  }

}