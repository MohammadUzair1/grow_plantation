import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  int plantationCount = 0;
  double survivalRate = 0.0;
  Map<String, int> speciesCounts = {};
  Map<String, int> statusCounts = {};

  DateTimeRange? selectedDateRange;
  String selectedLocation = 'All';
  String selectedSpecies = 'All';

  @override
  void initState() {
    super.initState();
    _generateReports();
  }

  Future<void> _generateReports() async {
    Query query = FirebaseFirestore.instance.collection('plants');

    if (selectedDateRange != null) {
      query = query
          .where('date',
              isGreaterThanOrEqualTo:
                  selectedDateRange!.start.toIso8601String())
          .where('date',
              isLessThanOrEqualTo: selectedDateRange!.end.toIso8601String());
    }
    if (selectedLocation != 'All') {
      query = query.where('location', isEqualTo: selectedLocation);
    }
    if (selectedSpecies != 'All') {
      query = query.where('specie', isEqualTo: selectedSpecies);
    }

    final querySnapshot = await query.get();
    final docs = querySnapshot.docs;
    final total = docs.length;
    int alive = 0;
    final Map<String, int> speciesMap = {};
    final Map<String, int> statusMap = {};

    for (final doc in docs) {
      final status = doc['health_status'] ?? 'Unknown';
      final specie = doc['specie'] ?? 'Unknown';

      if (status == 'Good' || status == 'Moderate') alive++;
      speciesMap[specie] = (speciesMap[specie] ?? 0) + 1;
      statusMap[status] = (statusMap[status] ?? 0) + 1;
    }

    setState(() {
      plantationCount = total;
      survivalRate = total > 0 ? (alive / total) * 100 : 0.0;
      speciesCounts = speciesMap;
      statusCounts = statusMap;
    });
  }

  Future<void> _selectDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => selectedDateRange = picked);
      _generateReports();
    }
  }

  void _setLocation(String? value) {
    if (value != null) {
      setState(() => selectedLocation = value);
      _generateReports();
    }
  }

  void _setSpecies(String? value) {
    if (value != null) {
      setState(() => selectedSpecies = value);
      _generateReports();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            children: [
              ElevatedButton.icon(
                onPressed: _selectDateRange,
                icon: const Icon(Icons.date_range),
                label: Text(selectedDateRange != null
                    ? '${DateFormat.yMMMd().format(selectedDateRange!.start)} - ${DateFormat.yMMMd().format(selectedDateRange!.end)}'
                    : 'Select Date Range'),
              ),
              const SizedBox(width: 12),
              //clear filter button
              if (selectedDateRange != null)
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      selectedDateRange = null;
                      selectedLocation = 'All';
                      selectedSpecies = 'All';
                    });
                    _generateReports();
                  },
                  child: const Text('Clear Filters'),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text('Plantation Count: $plantationCount',
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text('Survival Rate: ${survivalRate.toStringAsFixed(2)}%',
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          const Text('Species Distribution'),
          SizedBox(
            height: 220,
            child: SpeciesBarChart(speciesCounts: speciesCounts),
          ),
          const SizedBox(height: 24),
          const Text('Health Status Pie Chart'),
          SizedBox(
            height: 400,
            child: HealthStatusPieChart(statusCounts: statusCounts),
          ),
        ],
      ),
    );
  }
}

class SpeciesBarChart extends StatelessWidget {
  final Map<String, int> speciesCounts;

  const SpeciesBarChart({super.key, required this.speciesCounts});

  @override
  Widget build(BuildContext context) {
    final sorted = speciesCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final barData = sorted.take(5).toList();
    final maxY = barData.isNotEmpty
        ? barData.map((e) => e.value).reduce(max).toDouble()
        : 1;

    return BarChart(
      BarChartData(
        maxY: maxY + 2,
        barGroups: List.generate(barData.length, (i) {
          final entry = barData[i];
          return BarChartGroupData(
            x: i,
            barRods: [
              BarChartRodData(toY: entry.value.toDouble(), color: Colors.green)
            ],
          );
        }),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 42,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index >= 0 && index < barData.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: RotatedBox(
                      quarterTurns: 1,
                      child: Text(barData[index].key,
                          style: const TextStyle(fontSize: 10)),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true),
          ),
        ),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(show: true),
      ),
    );
  }
}

class HealthStatusPieChart extends StatelessWidget {
  final Map<String, int> statusCounts;

  const HealthStatusPieChart({super.key, required this.statusCounts});

  @override
  Widget build(BuildContext context) {
    final total = statusCounts.values.fold(0, (a, b) => a + b);
    final colors = [Colors.green, Colors.orange, Colors.red, Colors.grey];
    final sections = statusCounts.entries.toList();

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sections: List.generate(sections.length, (i) {
                final entry = sections[i];
                final percentage = total > 0 ? (entry.value / total) * 100 : 0;
                return PieChartSectionData(
                  color: colors[i % colors.length],
                  value: percentage.toDouble(),
                  // title: '${entry.key} (${entry.value})',
                  titleStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                );
              }),
              sectionsSpace: 2,
              centerSpaceRadius: 40,
            ),
          ),
        ),
        const SizedBox(height: 5),
        Wrap(
          spacing: 15,
          children: sections.map((entry) {
            final color = colors[sections.indexOf(entry) % colors.length];
            return Row(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  color: color,
                ),
                const SizedBox(width: 4),
                Text('${entry.key} (${entry.value})',
                    style: const TextStyle(fontSize: 12)),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}
