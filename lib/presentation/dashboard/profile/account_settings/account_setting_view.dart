import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../widgets/custom_textfield.dart';
import '../../../widgets/primary_button.dart';
import 'controller/account_settings_controller.dart';

class AccountSettingsView extends GetView<AccountSettingsController> {
  const AccountSettingsView({super.key});
  Future<void> _selectDate(BuildContext context) async {
    DateTime today = DateTime.now();
    DateTime tenYearsAgo = DateTime(today.year - 10, today.month, today.day);

    DateTime initialDate;
    try {
      initialDate = DateFormat('dd / MM / yyyy').parse(controller.dobController.text);
    } catch (e) {
      initialDate = today;
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: today,
    );

    if (picked != null) {
      if (picked.isAfter(tenYearsAgo)) {
        Get.snackbar(
          "Invalid Date",
          "You must be at least 10 years old to register.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      } else {
        controller.dobController.text = DateFormat('dd / MM / yyyy').format(picked);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Account Settings"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Center(
                    child: Column(
                      children: [
                        Obx(() => Stack(
                          alignment: Alignment.center,
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.grey[900],
                              backgroundImage: controller.getProfileImage(),
                            ),
                            Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black.withOpacity(0.4),
                              ),
                              child: const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 30),
                            ),
                          ],
                        )),
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: controller.pickImage,
                          child: const Text(
                            "Change Photo",
                            style: TextStyle(color: Color(0xFFD34E88), fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text("Personal Information", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  _buildField("Full Name", controller.fullNameController, "Full Name"),
                  const SizedBox(height: 16),
                  _buildField("Email Address", controller.emailController, "Email Address"),
                  const SizedBox(height: 16),
                  _buildField("Gender", null, "Gender", isDropdown: true),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => _selectDate(context),
                    child: AbsorbPointer(
                      child: _buildField("Date Of Birth", controller.dobController, "Date Of Birth"),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text("Change Password", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  _buildField("Current Password", controller.currentPasswordController, "Current Password", obscure: true),
                  const SizedBox(height: 16),
                  _buildField("New Password", controller.newPasswordController, "New Password", obscure: true),
                  const SizedBox(height: 16),
                  _buildField("Confirm new Password", controller.confirmPasswordController, "Confirm new Password", obscure: true),
                  const Spacer(),
                  const SizedBox(height: 30),
                  Obx(() => controller.isLoading.value
                      ? const Center(child: CircularProgressIndicator(color: Color(0xFFD34E88)))
                      : PrimaryButton(
                    text: "Save Changes",
                    onPressed: controller.saveChanges,
                  )),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildField(String label, TextEditingController? textController, String hint, {bool obscure = false, bool isDropdown = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        isDropdown
            ? Obx(() => Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF121212),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF1C1C1C)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: controller.selectedGender.value,
              isExpanded: true,
              dropdownColor: Colors.black,
              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
              items: controller.genderOptions.map((String value) {
                return DropdownMenuItem<String>(value: value, child: Text(value));
              }).toList(),
              onChanged: (val) => controller.selectedGender.value = val!,
            ),
          ),
        ))
            : CustomTextField(
          controller: textController!,
          hintText: hint,
          obscureText: obscure, label: label,
        ),
      ],
    );
  }
}