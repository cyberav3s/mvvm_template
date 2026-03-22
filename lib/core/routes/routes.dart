import 'package:get/get.dart';
import 'package:mvvm_template/core/bindings/home_binding.dart';
import 'package:mvvm_template/core/bindings/login_binding.dart';
import 'package:mvvm_template/core/routes/routes_name.dart';
import 'package:mvvm_template/view/auth/login_screen.dart';
import 'package:mvvm_template/view/home_screen.dart';
import 'package:mvvm_template/view/splash_screen.dart';

class AppRoutes {
  static List<GetPage<dynamic>> appRoutes() {
    return [
      GetPage(
        name: RoutesName.splashScreen,
        page: () => const SplashScreen(),
        transition: Transition.fade,
      ),
      GetPage(
        name: RoutesName.loginView,
        page: () => LoginScreen(),
        binding: LoginBinding(),
        transition: Transition.leftToRight,
      ),
      GetPage(
        name: RoutesName.homeScreen,
        page: () => const HomeScreen(),
        binding: HomeBinding(),
        transition: Transition.leftToRight,
      ),
    ];
  }
}
