import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/dashboard_top_bar.dart';
import '../controller/dashboard_controller.dart';


class RecommendView extends StatelessWidget {
  final DashboardController controller;
  RecommendView({super.key, required this.controller});


  final List<String> recommendations = [
    "High-Protein Breakfast Ideas",
    "15-Min Post-Workout Stretch",
    "Better Sleep Routine",
    "Hydration Tracking Tips",
    "Recommended Supplements",
    "Active Recovery Walks",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DashboardTopbar(
        title: "Recommended",
        controller: controller,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: recommendations.length,
        separatorBuilder: (context, index) => const Divider(height: 32),
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.pinkAccent,
              child: Icon(Icons.star, color: Colors.white, size: 18),
            ),
            title: Text(
              recommendations[index],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text("Picked for your goals"),
            onTap: () {},
          );
        },
      ),
    );
  }
}