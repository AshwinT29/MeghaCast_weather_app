import 'package:flutter/material.dart';

class RainProgressRow extends StatelessWidget {
  final String time;
  final double percent;

  const RainProgressRow({
    super.key,
    required this.time,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 50,
          child: Text(time),
        ),

        Expanded(
          child: LinearProgressIndicator(
            value: percent / 100,
            minHeight: 6,
          ),
        ),

        const SizedBox(width: 10),

        Text("${percent.toInt()}%"),
      ],
    );
  }
}
