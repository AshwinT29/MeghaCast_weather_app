import 'package:flutter/cupertino.dart';
import 'package:flutter_application_3/widgets/rain/rain_progress_row.dart';

import '../../data/models/hourly_rain_model.dart';

class RainSection extends StatelessWidget {
  final List<HourlyRain> hourlyRain;

  const RainSection({super.key, required this.hourlyRain});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: hourlyRain.take(6).map((rain) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: RainProgressRow(
            time: rain.time,
            percent: rain.chanceOfRain,
          ),

        );
      }).toList(),
    );
  }
}