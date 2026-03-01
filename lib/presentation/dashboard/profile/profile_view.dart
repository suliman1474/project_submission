import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_task/core/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/routes/app_routes.dart';
import '../../widgets/dashboard_top_bar.dart';
import '../../widgets/profile_setting_tile.dart';
import '../controller/dashboard_controller.dart';

class ProfileView extends StatelessWidget {
  final DashboardController controller;
  const ProfileView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DashboardTopbar(
        title: "Profile",
        controller: controller,
        showLogout: false, // Title is centered, no logout icon in appbar
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // User Header Section
            Row(
              children: [
                Obx(() {
                  final user = controller.user.value;
                  final String? imagePath = user?.profileImageUrl;

                  return CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.grey[900],
                    // Logic: If path exists and file exists locally, show FileImage, else show AssetImage
                    backgroundImage: (imagePath != null && imagePath.isNotEmpty && File(imagePath).existsSync())
                        ? FileImage(File(imagePath)) as ImageProvider
                        : const AssetImage(AppAssets.userAvatar),
                  );
                }),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                 Obx(()=>    Text(
                   controller.user.value != null?   controller.user.value!.fullName: 'N/A' ,
                   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                 )),
                    const SizedBox(height: 4),
                    Obx(() {
                      // Extract the year from the createdAt DateTime object
                      final String joinYear = controller.user.value != null
                          ? controller.user.value!.createdAt.year.toString()
                          : "2023"; // Fallback year if user is null

                      return Text(
                        "Training with PR Since $joinYear",
                        style: TextStyle(color: Colors.grey[400], fontSize: 14),
                      );
                    }),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Subscription Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFD34E88), // Brand Pink
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                   CircleAvatar(
                    backgroundColor: Colors.white24,
                    child: Image.asset(AppAssets.annualSubscription),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Annual Subscription",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16,color: Colors.white),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Cancel anytime • No commitment",
                          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text("PRO", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold,color: Colors.white)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Settings List using the updated ProfileSettingTile
            ProfileSettingTile(
              title: "Account Settings",
              imagePath: AppAssets.accountSettings,
              onTap: () {
                Get.toNamed(AppRoutes.accountSettings);
              },
            ),
            ProfileSettingTile(
              title: "Subscription Management",
              imagePath: AppAssets.subscriptionManagement,
              onTap: () {},
            ),
            ProfileSettingTile(
              title: "Cycle Awareness",
              imagePath: AppAssets.cycleAwareness,
              onTap: () {},
            ),
            ProfileSettingTile(
              title: "Mindset",
              imagePath: AppAssets.mindset,
              onTap: () {},
            ),
            ProfileSettingTile(
              title: "Notifications",
              imagePath: AppAssets.notifications,
              onTap: () {},
            ),
            ProfileSettingTile(
              title: "Help & Support",
              imagePath: AppAssets.helpSupport,
              onTap: () {},
            ),
            const SizedBox(height: 12),

            // Logout Button
            InkWell(
              onTap: controller.logout,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: const Color(0xFF121212),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF1C1C1C)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout, color: Colors.white, size: 20),
                    SizedBox(width: 12),
                    Text(
                      "Log Out",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}