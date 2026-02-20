
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class DailyForecastGraph extends StatelessWidget {
  final List<double> weeklyTemps;

  const DailyForecastGraph({super.key, required this.weeklyTemps});

  @override
  Widget build(BuildContext context) {
    if (weeklyTemps.isEmpty) {
      return const Center(child: Text("No Data"));
    }

    final double minTemp =
    weeklyTemps.reduce((a, b) => a < b ? a : b);

    final double maxTemp =
    weeklyTemps.reduce((a, b) => a > b ? a : b);

    const days = ["Mon","Tue","Wed","Thu","Fri","Sat","Sun"];

    return LineChart(
      LineChartData(
        minY: minTemp - 2,
        maxY: maxTemp + 2,

        gridData: FlGridData(
          show: true,
          horizontalInterval: (maxTemp - minTemp) / 4,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: Colors.grey.withOpacity(0.2),
              strokeWidth: 1,
            );
          },
        ),

        borderData: FlBorderData(show: false),

        titlesData: FlTitlesData(

          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              interval: (maxTemp - minTemp) / 4,
              getTitlesWidget: (value, meta) {
                return Text(
                  "${value.toInt()}°",
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                );
              },
            ),
          ),

          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),

          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),

          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (value, meta) {
                const days = [
                  "Mon", "Tue", "Wed", "Thu",
                  "Fri", "Sat", "Sun"
                ];

                int index = value.toInt();
                if (index >= 0 && index < days.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      days[index],
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),

        lineBarsData: [
          LineChartBarData(
            spots: List.generate(
              weeklyTemps.length,
                  (i) => FlSpot(i.toDouble(), weeklyTemps[i]),
            ),
            isCurved: true,
            curveSmoothness: 0.4,
            barWidth: 4,
            gradient: const LinearGradient(
              colors: [Colors.blue, Colors.cyan],
            ),
            dotData: const FlDotData(show: true),

            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  Colors.blue.withOpacity(0.3),
                  Colors.transparent,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
    );


  }
}