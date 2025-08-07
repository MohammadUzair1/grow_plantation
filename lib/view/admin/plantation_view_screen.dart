import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class PlantationViewScreen extends StatefulWidget {
  const PlantationViewScreen({super.key});

  @override
  State<PlantationViewScreen> createState() => _PlantationViewScreenState();
}

class _PlantationViewScreenState extends State<PlantationViewScreen> {
  String? selectedStatus;
  DateTimeRange? selectedDateRange;
  double? lat;
  double? lng;

  Query buildQuery() {
    Query query = FirebaseFirestore.instance.collection('plants');

    if (selectedStatus != null) {
      query = query.where('health_status', isEqualTo: selectedStatus);
    }

    if (selectedDateRange != null) {
      query = query
          .where('date',
              isGreaterThanOrEqualTo:
                  selectedDateRange!.start.toIso8601String())
          .where('date',
              isLessThanOrEqualTo: selectedDateRange!.end.toIso8601String());
    }

    return query;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Wrap(
            spacing: 10,
            children: [
              DropdownButton<String>(
                hint: const Text('Filter by Status'),
                value: selectedStatus,
                items: const [
                  DropdownMenuItem(value: 'Good', child: Text('Good')),
                  DropdownMenuItem(value: 'Moderate', child: Text('Moderate')),
                  DropdownMenuItem(value: 'Poor', child: Text('Poor')),
                ],
                onChanged: (value) => setState(() => selectedStatus = value),
              ),
              ElevatedButton(
                onPressed: () async {
                  final picked = await showDateRangePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) {
                    setState(() => selectedDateRange = picked);
                  }
                },
                child: const Text('Pick Date Range'),
              ),
              if (selectedStatus != null || selectedDateRange != null)
                TextButton(
                  onPressed: () {
                    setState(() {
                      selectedStatus = null;
                      selectedDateRange = null;
                    });
                  },
                  child: const Text('Clear Filters'),
                ),
            ],
          ),
        ),
        Expanded(
          child: StreamBuilder(
            stream: buildQuery().snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final docs = snapshot.data?.docs ?? [];

              return ListView.builder(
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final plant = docs[index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      leading: Image.network(
                        plant['image'],
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                      title: Text('Specie: ${plant['specie']}'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Status: ${plant['health_status']}'),
                          Text('Stage: ${plant['growth_stage']}'),
                          Text('Updated by: ${plant['last_updated_by']}'),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
