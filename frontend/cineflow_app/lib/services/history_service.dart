import '../models/clip_model.dart';

class HistoryService {

  static List<List<ClipModel>> undoStack = [];

  static List<List<ClipModel>> redoStack = [];

  static void saveState(List<ClipModel> clips) {

    undoStack.add(

      clips.map(
            (clip) => clip.copyWith(),
      ).toList(),

    );

    redoStack.clear();
  }

}