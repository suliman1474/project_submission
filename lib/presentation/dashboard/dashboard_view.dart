import 'package:flutter/material.dart';
import 'package:flutter_task/core/constants/app_assets.dart';
import 'package:get/get.dart';
import '../widgets/custom_navbar_item.dart';
import 'controller/dashboard_controller.dart';


class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(
        index: controller.selectedIndex.value,
        children: controller.screens,
      )),
      bottomNavigationBar: Obx(
            () => Theme(
          data: ThemeData(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: BottomNavigationBar(
            currentIndex: controller.selectedIndex.value,
            onTap: controller.changeIndex,
            type: BottomNavigationBarType.fixed,
            backgroundColor: const Color(0xFF0A0A0A),
            selectedItemColor: const Color(0xFFD34E88), // Brand Pink
            unselectedItemColor: Colors.white.withOpacity(0.7),
            selectedFontSize: 10,
            unselectedFontSize: 10,
            showUnselectedLabels: true,
       
            items: [
              BottomNavigationBarItem(
                icon: CustomNavbarItem(
                  iconPath: AppAssets.home,
                  label: "Home",
                  isActive: controller.selectedIndex.value == 0,
                ),
                label: '', // Leave empty as the custom widget handles the label
              ),

              BottomNavigationBarItem(
                icon: CustomNavbarItem(
                  iconPath: AppAssets.library,
                  label: "Library",
                  isActive: controller.selectedIndex.value == 1,
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: CustomNavbarItem(
                  iconPath: AppAssets.journal,
                  label: "Journal",
                  isActive: controller.selectedIndex.value == 2,
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: CustomNavbarItem(
                  iconPath: AppAssets.recommend,
                  label: "Recommend",
                  isActive: controller.selectedIndex.value == 3,
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: CustomNavbarItem(
                  iconPath: AppAssets.profile,
                  label: "Profile",
                  isActive: controller.selectedIndex.value == 4,
                ),
                label: '',
              ),
            ],
          ),
        ),
      ),
    );
  }


}