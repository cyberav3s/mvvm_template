import 'package:get/get.dart';
import 'package:mvvm_template/view_models/services/splash_services.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    injectService();
  }

  void injectService() {
    Get.put(SplashServices());
  }
}