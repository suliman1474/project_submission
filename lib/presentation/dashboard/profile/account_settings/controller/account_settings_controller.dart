import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/services/user_services.dart';
import '../../../../../data/models/user_model.dart';
import '../../../controller/dashboard_controller.dart';

class AccountSettingsController extends GetxController {
  final UserService _userService = UserService();
  final ImagePicker _picker = ImagePicker();

  var isLoading = false.obs;
  var selectedGender = "".obs;
  var pickedImage = Rxn<File>();
  var profileImageUrl = "".obs;

  late TextEditingController fullNameController;
  late TextEditingController emailController;
  late TextEditingController dobController;
  late TextEditingController currentPasswordController;
  late TextEditingController newPasswordController;
  late TextEditingController confirmPasswordController;

  final List<String> genderOptions = ["Male", "Female", "Other"];

  @override
  void onInit() {
    super.onInit();
    final user = Get.find<DashboardController>().user.value!;

    fullNameController = TextEditingController(text: user.fullName);
    emailController = TextEditingController(text: user.email);
    dobController = TextEditingController(text: user.dob);
    selectedGender.value = user.gender;
    profileImageUrl.value = user.profileImageUrl ?? "";

    currentPasswordController = TextEditingController();
    newPasswordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      pickedImage.value = File(image.path);
    }
  }

  ImageProvider getProfileImage() {
    if (pickedImage.value != null) {
      return FileImage(pickedImage.value!);
    } else if (profileImageUrl.value.isNotEmpty) {
      if (profileImageUrl.value.startsWith('http')) {
        return NetworkImage(profileImageUrl.value);
      } else {
        return FileImage(File(profileImageUrl.value));
      }
    } else {
      return const AssetImage(AppAssets.changePhoto);
    }
  }


  Future<void> saveChanges() async {
    String currentPass = currentPasswordController.text.trim();
    String newPass = newPasswordController.text.trim();
    String confirmPass = confirmPasswordController.text.trim();

    if (newPass.isNotEmpty || confirmPass.isNotEmpty) {
      if (currentPass.isEmpty) {
        Get.snackbar("Error", "Please enter your current password to make changes",
            backgroundColor: Colors.redAccent, colorText: Colors.white);
        return;
      }

      if (newPass.length < 6) {
        Get.snackbar("Error", "New password must be at least 6 characters",
            backgroundColor: Colors.redAccent, colorText: Colors.white);
        return;
      }

      if (newPass != confirmPass) {
        Get.snackbar("Error", "New passwords do not match",
            backgroundColor: Colors.redAccent, colorText: Colors.white);
        return;
      }

      try {
        isLoading.value = true;
        User? user = FirebaseAuth.instance.currentUser;

        AuthCredential credential = EmailAuthProvider.credential(
          email: user!.email!,
          password: currentPass,
        );

        await user.reauthenticateWithCredential(credential);
        await user.updatePassword(newPass);

      } catch (e) {
        isLoading.value = false;
        Get.snackbar("Auth Error", "Current password is incorrect",
            backgroundColor: Colors.redAccent, colorText: Colors.white);
        return;
      }
    }

    if (fullNameController.text.trim().isEmpty) {
      Get.snackbar("Error", "Full Name cannot be empty",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }

    try {
      if (!isLoading.value) isLoading.value = true;
      final String uid = FirebaseAuth.instance.currentUser!.uid;
      String? finalPath = profileImageUrl.value;

      if (pickedImage.value != null) {
        finalPath = await _userService.saveImageLocally(uid, pickedImage.value!);
      }

      final currentUser = Get.find<DashboardController>().user.value!;
      final updatedUser = UserModel(
        uid: uid,
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        gender: selectedGender.value,
        dob: dobController.text.trim(),
        profileImageUrl: finalPath,
        createdAt: currentUser.createdAt,
        isPro: currentUser.isPro,
      );

      await _userService.updateUserDetails(updatedUser);
      await Get.find<DashboardController>().fetchUser();

      Get.back();
      Get.snackbar("Success", "Profile updated successfully",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(),
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}