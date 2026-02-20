import 'package:flutter/material.dart';
import 'package:flutter_application_3/core/colors.dart';
import 'package:flutter_application_3/widgets/forecast/daily_forecast_graph.dart';
import 'package:flutter_application_3/data/models/weather_model.dart';

class DailyForecast extends StatelessWidget {
  final String dayName;
  final String condition;
  final double maxTemp;
  final double minTemp;
  final String icon;
  final WeatherModel weather;

  const DailyForecast({
    super.key,
    required this.dayName,
    required this.condition,
    required this.maxTemp,
    required this.minTemp,
    required this.icon,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    final List<double> weeklyTemps =
    weather.daily.map((e) => e.maxTemp).toList();

    return Container(
      height: size.height * 0.26,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.chipSelected,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [

          Row(
            children: [
              const Icon(Icons.calendar_month),
              SizedBox(width: size.width * 0.02),
              const Text(
                "Daily forecast",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          SizedBox(height: size.height * 0.015),

          Expanded(
            child: DailyForecastGraph(
              weeklyTemps: weeklyTemps,
            ),
          ),

        ],
      ),
    );
  }
}