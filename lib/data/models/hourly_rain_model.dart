class HourlyRain {
  final String time;
  final double chanceOfRain;

  HourlyRain({
    required this.time,
    required this.chanceOfRain,
  });

  factory HourlyRain.fromJson(Map<String, dynamic> json) {
    return HourlyRain(
      time: json['time'],
      chanceOfRain: (json['chance_of_rain'] as num).toDouble(),
    );
  }
}