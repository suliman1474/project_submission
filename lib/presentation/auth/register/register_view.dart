import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/primary_button.dart';
import 'controller/register_controller.dart';
import 'package:intl/intl.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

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
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: const Text("Create Account"),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      "Let's get you set up",
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Create your account to start your training journey.",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 32),
                    CustomTextField(
                      label: "Full Name",
                      controller: controller.fullNameController,
                      hintText: "Full Name",
                      prefixIcon: const Icon(Icons.person_outline),
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      label: "Email Address",
                      controller: controller.emailController,
                      hintText: "Email",
                      prefixIcon: const Icon(Icons.email_outlined),
                    ),
                    const SizedBox(height: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Gender", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                        const SizedBox(height: 8),
                        Obx(() => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Theme.of(context).inputDecorationTheme.fillColor ?? Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: controller.selectedGender.value.isEmpty ? null : controller.selectedGender.value,
                              hint: const Text("Add Gender", style: TextStyle(color: Colors.white70)),
                              isExpanded: true,
                              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
                              dropdownColor: Theme.of(context).scaffoldBackgroundColor,
                              items: controller.genderOptions.map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                              onChanged: (newValue) {
                                if (newValue != null) controller.selectedGender.value = newValue;
                              },
                            ),
                          ),
                        )),
                      ],
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () => _selectDate(context),
                      child: AbsorbPointer(
                        child: CustomTextField(
                          label: "Date Of Birth",
                          controller: controller.dobController,
                          hintText: "DD / MM / YYYY",
                          prefixIcon: const Icon(Icons.calendar_today_outlined),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      label: "Password",
                      controller: controller.passwordController,
                      obscureText: true,
                      hintText: "password",
                      prefixIcon: const Icon(Icons.lock_outline),
                    ),

                    // This pushes the button to the bottom
                    const Spacer(),

                    const SizedBox(height: 40),
                    Obx(() => controller.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : PrimaryButton(
                      text: "Create Account",
                      onPressed: controller.register,
                      showArrow: true,
                    )),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}