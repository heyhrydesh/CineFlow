import 'package:flutter/material.dart';
import '../models/media_model.dart';

class MediaService {

  static ValueNotifier<List<MediaModel>> mediaNotifier =
      ValueNotifier([]);

  static void addMedia(MediaModel media) {

    mediaNotifier.value = [
      ...mediaNotifier.value,
      media,
    ];
  }
}