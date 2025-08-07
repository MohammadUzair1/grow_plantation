// 🎯 USER REPORT SCREEN WITH FULL METRICS

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grow_plantation3/controllers/user_report_controller.dart';
import 'package:intl/intl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'widgets/pie_chart_widget.dart';

class UserReportScreen extends StatelessWidget {
  final controller = Get.put(UserReportController());

  UserReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId != null) controller.fetchReportData(userId);

    return Scaffold(
      appBar: AppBar(title: const Text("My Plantation Report")),
      body: Obx(() {
        return controller.total.value == 0
            ? const Center(child: Text("No plantations found"))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _buildCard(
                            "Total", controller.total.value, Colors.blue),
                        _buildCard("Good", controller.good.value, Colors.green),
                      ],
                    ),
                    Row(
                      children: [
                        _buildCard("Moderate", controller.moderate.value,
                            Colors.orange),
                        _buildCard("Poor", controller.poor.value, Colors.red),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Average Survival Rate: ${controller.averageSurvival.value.toStringAsFixed(1)}%",
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    PieChartWidget(
                      good: controller.good.value,
                      moderate: controller.moderate.value,
                      poor: controller.poor.value,
                    ),
                    const SizedBox(height: 20),
                    Divider(thickness: 1.2),
                    _infoTile("Most Common Growth Stage",
                        controller.mostCommonStage.value),
                    _infoTile("Most Recent Plantation",
                        controller.latestPlantationDate.value),
                    _infoTile("Unique Species Planted",
                        controller.speciesCount.value.toString()),
                  ],
                ),
              );
      }),
    );
  }

  Widget _buildCard(String title, int count, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        margin: const EdgeInsets.all(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(title,
                  style: TextStyle(color: color, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(count.toString(), style: const TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(String label, String value) {
    return ListTile(
      title: Text(label),
      subtitle: Text(value.isEmpty ? 'N/A' : value),
    );
  }
}
