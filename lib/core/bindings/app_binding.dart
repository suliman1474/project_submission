import 'package:get/get.dart';

import '../../presentation/auth/login/controller/login_controller.dart';
import '../../presentation/auth/register/controller/register_controller.dart';
import '../../presentation/dashboard/controller/dashboard_controller.dart';
import '../../presentation/dashboard/profile/account_settings/controller/account_settings_controller.dart';




class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController(), fenix: true);
    Get.lazyPut<RegisterController>(() => RegisterController(), fenix: true);
    Get.lazyPut<DashboardController>(() => DashboardController(), fenix: true);
    Get.lazyPut<AccountSettingsController>(() => AccountSettingsController(), fenix: true);
  }
}