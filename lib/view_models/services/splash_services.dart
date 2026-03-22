import 'dart:async';
import 'package:get/get.dart';
import 'package:mvvm_template/core/routes/routes_name.dart';
import 'package:mvvm_template/view_models/controller/user_preference/user_preferences_controller.dart';

class SplashServices extends GetxService {
  UserPreference userPreference = UserPreference();

  @override
  void onInit() {
    userPreference.getUser().then((value) {
      if (value.token != null) {
        Get.toNamed(RoutesName.homeScreen);
      } else {
        Timer(const Duration(seconds: 2), () {
          Get.toNamed(RoutesName.loginView);
        });
      }
    });
    super.onInit();
  }
}
