import 'dart:typed_data';

import 'package:video_thumbnail/video_thumbnail.dart';

class ThumbnailService {

  static Future<Uint8List?> generateThumbnail(
    String videoPath,
  ) async {

    return await VideoThumbnail.thumbnailData(
      video: videoPath,

      imageFormat: ImageFormat.PNG,

      maxWidth: 120,

      quality: 70,
    );
  }
}