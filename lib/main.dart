import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mvvm_template/core/bindings/app_binding.dart';
import 'package:mvvm_template/core/localization/languages.dart';
import 'package:mvvm_template/core/routes/routes.dart';
import 'package:mvvm_template/core/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      translations: Languages(),
      locale: const Locale("en", "US"),
      fallbackLocale: const Locale("en", "US"),
      theme: AppTheme().theme,
      initialBinding: AppBinding(),
      getPages: AppRoutes.appRoutes(),
    );
  }
}
