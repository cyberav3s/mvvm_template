import 'package:flutter/material.dart';
import 'package:mvvm_template/core/colors/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 28,
          height: 28,
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.blackColor),
            strokeWidth: 2.0,
          ),
        ),
      ),
    );
  }
}
