import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_task/core/services/auth_services.dart';
import 'package:flutter_task/core/services/user_services.dart';
import 'package:flutter_task/data/models/user_model.dart';
import 'package:flutter_task/presentation/dashboard/home/home_view.dart';
import 'package:flutter_task/presentation/dashboard/journal/journal_view.dart';
import 'package:flutter_task/presentation/dashboard/library/library_view.dart';
import 'package:flutter_task/presentation/dashboard/recommend/recommend_view.dart';
import 'package:get/get.dart';

import '../../../../core/routes/app_routes.dart';
import '../profile/profile_view.dart';



class DashboardController extends GetxController {
  final AuthService _authService =AuthService();
  final UserService _userService = UserService();

  var selectedIndex = 0.obs; // Default to Profile (index 4) as per your image

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
  var user = Rxn<UserModel>();

  final List<String> dummyList = [
    "Daily Mindset Audio",
    "Quick Morning Journal",
    "Cycle Phase Overview",
    "Workout Library",
    "Current Subscriptions",
    "App Settings & Support",
  ];
  late List<Widget> screens;

  @override
  void onInit() {
    super.onInit();
      fetchUser();
    screens = [
      HomeView(controller: this),
      LibraryView(controller: this),
      JournalView(controller: this),
      RecommendView(controller: this),
      ProfileView(controller: this),

    ];
  }


  Future<void> fetchUser() async {
    final uid = _authService.currentUser?.uid;
    if (uid != null) {

      user.value= (await _userService.getUser(uid))!;

    }
  }

  Future<void> logout() async {
    await _authService.logout();
    Get.offAllNamed(AppRoutes.login);
  }
}