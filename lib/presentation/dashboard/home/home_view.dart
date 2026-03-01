import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/dashboard_top_bar.dart';
import '../controller/dashboard_controller.dart';


class HomeView extends GetView<DashboardController> {
  const HomeView({super.key, required DashboardController controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DashboardTopbar(
      title: "Home",
      controller: controller,

    ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              // Check if user data is still null
              if (controller.user.value == null) {
                return const Row(
                  children: [
                    Text("Welcome, ", style: TextStyle(fontSize: 20)),
                    SizedBox(width: 8),
                    SizedBox(
                      height: 15,
                      width: 15,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ],
                );
              }

              // Determine prefix based on gender stored in Firestore
              final user = controller.user.value!;
              String prefix = "";
              if (user.gender.toLowerCase() == "male") {
                prefix = "Mr. ";
              } else if (user.gender.toLowerCase() == "female") {
                prefix = "Mrs. ";
              }

              return Text(
                "Welcome, $prefix${user.fullName}",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              );
            }),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: controller.dummyList.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(controller.dummyList[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}