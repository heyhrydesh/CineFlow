class ClipModel {
  double left;

  double width;

  double top;

  String title;

  int track;

  String? filePath;

  List<String> thumbnails;

  ClipModel({
    required this.left,
    required this.width,
    required this.top,
    required this.title,
    required this.track,
    this.filePath,
    this.thumbnails = const [],
  });

 ClipModel copyWith({
  double? left,
  double? width,
  double? top,
  String? title,
  int? track,
  String? filePath,
}) {

  return ClipModel(
    left: left ?? this.left,
    width: width ?? this.width,
    top: top ?? this.top,
    title: title ?? this.title,
    track: track ?? this.track,
    filePath: filePath ?? this.filePath,
    thumbnails: List.from(thumbnails),
  );
}
}