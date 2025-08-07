// 🎯 USER REPORT CONTROLLER (Expanded)

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class UserReportController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final RxInt total = 0.obs;
  final RxInt good = 0.obs;
  final RxInt moderate = 0.obs;
  final RxInt poor = 0.obs;
  final RxDouble averageSurvival = 0.0.obs;

  final RxString mostCommonStage = ''.obs;
  final RxString latestPlantationDate = ''.obs;
  final RxInt speciesCount = 0.obs;

  Future<void> fetchReportData(String userId) async {
    final snapshot = await _firestore
        .collection('plants')
        .where('uid', isEqualTo: userId)
        .get();

    final docs = snapshot.docs;
    if (docs.isEmpty) return;

    total.value = docs.length;
    int goodCount = 0, moderateCount = 0, poorCount = 0;
    double survivalSum = 0.0;

    final Set<String> speciesSet = {};
    final Map<String, int> growthStageCount = {};
    DateTime latestDate = DateTime(2000);

    for (var doc in docs) {
      final data = doc.data();
      final status = data['health_status'] ?? '';
      final specie = data['specie'] ?? '';
      final stage = data['growth_stage'] ?? '';

      // Simulated survival rate based on status
      double rate = 0.0;
      if (status == 'Good') {
        goodCount++;
        rate = 1.0;
      } else if (status == 'Moderate') {
        moderateCount++;
        rate = 0.5;
      } else if (status == 'Poor') {
        poorCount++;
        rate = 0.0;
      }
      survivalSum += rate * 100;

      speciesSet.add(specie);
      growthStageCount[stage] = (growthStageCount[stage] ?? 0) + 1;

      final dateStr = data['date'];
      if (dateStr != null) {
        final parsed = DateTime.tryParse(dateStr);
        if (parsed != null && parsed.isAfter(latestDate)) {
          latestDate = parsed;
        }
      }
    }

    good.value = goodCount;
    moderate.value = moderateCount;
    poor.value = poorCount;
    averageSurvival.value = survivalSum / docs.length;

    if (growthStageCount.isNotEmpty) {
      mostCommonStage.value = growthStageCount.entries
          .reduce((a, b) => a.value > b.value ? a : b)
          .key;
    }

    latestPlantationDate.value = DateFormat.yMMMd().format(latestDate);
    speciesCount.value = speciesSet.length;
  }
}
