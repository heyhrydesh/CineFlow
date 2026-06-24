class TimecodeUtil {
  static String format(double seconds) {
    Duration duration = Duration(
      milliseconds: (seconds * 1000).toInt(),
    );

    String twoDigits(int n) {
      return n.toString().padLeft(2, '0');
    }

    final hours = twoDigits(duration.inHours);

    final minutes = twoDigits(
      duration.inMinutes.remainder(60),
    );

    final secs = twoDigits(
      duration.inSeconds.remainder(60),
    );

    return "$hours:$minutes:$secs";
  }
}