import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PieChartWidget extends StatelessWidget {
  final int good, moderate, poor;

  const PieChartWidget(
      {super.key,
      required this.good,
      required this.moderate,
      required this.poor});

  @override
  Widget build(BuildContext context) {
    final total = good + moderate + poor;

    if (total == 0) {
      return const Center(child: Text("No data for pie chart"));
    }

    return SizedBox(
      height: 200,
      child: PieChart(
        PieChartData(
          sections: [
            PieChartSectionData(
              color: Colors.green,
              value: good.toDouble(),
              title: "Good",
              radius: 50,
            ),
            PieChartSectionData(
              color: Colors.orange,
              value: moderate.toDouble(),
              title: "Moderate",
              radius: 50,
            ),
            PieChartSectionData(
              color: Colors.red,
              value: poor.toDouble(),
              title: "Poor",
              radius: 50,
            ),
          ],
        ),
      ),
    );
  }
}
