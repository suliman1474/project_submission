import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/dashboard_top_bar.dart';
import '../controller/dashboard_controller.dart';


class LibraryView extends StatelessWidget {
  final DashboardController controller;
  LibraryView({super.key, required this.controller});


  final List<String> categories = [
    "Strength Training",
    "Yoga & Mobility",
    "Cardio Workouts",
    "Mindfulness & Meditation",
    "Nutrition Guides",
    "Recovery Sessions",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DashboardTopbar(
        title: "Library",
        controller: controller,

      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return ListTile(
            tileColor: Theme.of(context).cardColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            leading: const Icon(Icons.folder_outlined),
            title: Text(
              categories[index],
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          );
        },
      ),
    );
  }
}