import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/dashboard_top_bar.dart';
import '../controller/dashboard_controller.dart';


class JournalView extends StatelessWidget {
  final DashboardController controller;
  JournalView({super.key, required this.controller});



  final List<String> journalPrompts = [
    "Morning Gratitude",
    "Daily Mood Tracker",
    "Evening Reflection",
    "Sleep Quality Notes",
    "Weekly Goal Setting",
    "Training Breakthroughs",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DashboardTopbar(
        title: "Journal",
        controller: controller,

      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: journalPrompts.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(Icons.edit_note),
              title: Text(journalPrompts[index]),
              subtitle: const Text("Tap to write..."),
              trailing: const Icon(Icons.add, size: 20),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}