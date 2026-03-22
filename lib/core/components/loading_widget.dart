import 'package:flutter/material.dart';
import 'package:mvvm_template/core/colors/app_colors.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 28,
        height: 28,
        child: CircularProgressIndicator.adaptive(
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.blackColor),
          strokeWidth: 2.0,
        ),
      ),
    );
  }
}
