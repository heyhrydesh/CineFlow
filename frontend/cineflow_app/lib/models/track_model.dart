class TrackModel {

  String name;

  bool locked;

  bool muted;

  TrackModel({

    required this.name,

    this.locked = false,

    this.muted = false,
  });
}