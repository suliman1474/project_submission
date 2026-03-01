import 'package:flutter/material.dart';
import 'package:flutter_task/core/constants/app_assets.dart';
import 'package:flutter_task/presentation/widgets/social_buttons.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/primary_button.dart';
import 'controller/login_controller.dart';

class LoginView extends GetView<LoginController> {
   LoginView({super.key});
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A), // Rich black background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: const Text("Sign In", style: TextStyle(color: Colors.white, fontSize: 18)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Logo section
            Center(
              child: Image.asset(
               AppAssets.logo, // Ensure your logo path is correct
                height: 150,
              ),
            ),
            const SizedBox(height: 40),

        Form(
          key: _formKey,
          child: Column(
            children: [

              /// Email Field
              CustomTextField(
                label: "Email Address",
                controller: controller.emailController,
                hintText: "Enter Email",
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(
                  Icons.email_outlined,
                  color: Colors.white70,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email is required";
                  }
                  if (!GetUtils.isEmail(value.trim())) {
                    return "Enter a valid email";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              /// Password Field
              CustomTextField(
                label: "Password",
                controller: controller.passwordController,
                hintText: "Password",
                obscureText: true,
                prefixIcon: const Icon(
                  Icons.lock_outline,
                  color: Colors.white70,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Password is required";
                  }
                  if (value.length < 6) {
                    return "Password must be at least 6 characters";
                  }
                  return null;
                },
              ),
            ],
          ),
        ),

            // Forgot Password
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: const Text("Forgot Password?",
                    style: TextStyle(color: Color(0xFFD34E88), fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 10),

            // Sign In Button
            Obx(() => controller.isLoading.value
                ? const Center(child: CircularProgressIndicator(color: Color(0xFFD34E88)))
                : SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD34E88), // Brand Pink
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: (){
                  if(_formKey.currentState!.validate()){
                    controller.login();
                  }
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Sign In", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 18, color: Colors.white),
                  ],
                ),
              ),
            )),

            const SizedBox(height: 30),
            const Center(child: Text("Or Continue With", style: TextStyle(color: Colors.grey))),
            const SizedBox(height: 20),

            // Social Buttons
            Row(
              children: [
                SocialButtons(icon: Icons.facebook, backgroundColor: const Color(0xFF3B5998), onTap: () {  },),
                const SizedBox(width: 16),
                SocialButtons(icon: Icons.g_mobiledata, isGoogle: true, backgroundColor: const Color(0xFFDB4437), onTap: () {  },),
              ],
            ),
            const SizedBox(height: 30),

            // Bottom Sign Up Text
            Center(
              child: GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.register),
                child: RichText(
                  text: const TextSpan(
                    text: "Don't Have An Account? ",
                    style: TextStyle(color: Colors.white70),
                    children: [
                      TextSpan(
                        text: "Sign Up",
                        style: TextStyle(color: Color(0xFFD34E88), fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }


}