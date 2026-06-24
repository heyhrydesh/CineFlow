import 'package:flutter/material.dart';

import '../models/clip_model.dart';

class TimelineService {

  static ValueNotifier<List<ClipModel>> clipsNotifier =
      ValueNotifier([]);

  static void addClip(ClipModel clip) {

    clipsNotifier.value = [
      ...clipsNotifier.value,
      clip,
    ];
  }

  static void update() {

    clipsNotifier.value = [
      ...clipsNotifier.value,
    ];
  }

}