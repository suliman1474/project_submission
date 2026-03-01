import 'package:flutter/material.dart';
import 'package:flutter_task/core/services/auth_services.dart';
import 'package:flutter_task/core/services/user_services.dart';
import 'package:get/get.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../data/models/user_model.dart';


class RegisterController extends GetxController {
  final AuthService _authService =AuthService();
  final UserService _userService = UserService();

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final dobController = TextEditingController();
  var selectedGender = "".obs;
  final List<String> genderOptions = ["Male", "Female"];
  var isLoading = false.obs;

  Future<void> register() async {
    try {
      isLoading.value = true;

      final credential = await _authService.register(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      final newUser = UserModel(
        uid: credential.user!.uid,
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        gender: selectedGender.value,
        dob: dobController.text.trim(),
        createdAt: DateTime.now(),
        isPro: false,
      );

      await _userService.saveUser(newUser);

      Get.offAllNamed(AppRoutes.dashboard);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}