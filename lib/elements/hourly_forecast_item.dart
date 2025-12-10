import 'package:flutter/material.dart';

class HourlyForecastItem extends StatelessWidget {
  final String time;
  final IconData weatherIcon;
  final double tempC;
  const HourlyForecastItem({
    super.key,
    required this.time,
    required this.weatherIcon,
    required this.tempC,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12)
        ),
        child: Column(
          children: [
            Text(
              time,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(
              height: 8,
            ),

            Icon(
              weatherIcon,
              size: 32,
            ),

            const SizedBox(
              height: 8,
            ),

            Text(
              '${tempC.toStringAsFixed(2)}° C',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold
              ),
            ),
          ],
        ),
      ),
    );
  }
}