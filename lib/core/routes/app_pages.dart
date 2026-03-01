import 'package:flutter_task/presentation/dashboard/profile/account_settings/account_setting_view.dart';
import 'package:get/get.dart';

import '../../presentation/auth/login/login_view.dart';
import '../../presentation/auth/register/register_view.dart';

import '../../presentation/dashboard/dashboard_view.dart';
import '../../presentation/splash/splash_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashView()),
    GetPage(name: AppRoutes.login, page: () => LoginView()),
    GetPage(name: AppRoutes.register, page: () => const RegisterView()),
    GetPage(name: AppRoutes.dashboard, page: () => const DashboardView()),
    GetPage(name: AppRoutes.accountSettings, page: () => const AccountSettingsView()),
  ];
}