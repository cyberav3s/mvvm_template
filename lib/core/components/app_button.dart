import 'package:flutter/material.dart';
import 'package:mvvm_template/core/colors/app_colors.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    this.isLoading = false,
    required this.title,
    this.width = 100,
    this.height = 40,
    required this.onPress,
    this.textColor = AppColors.whiteColor,
    this.bgColor = AppColors.btnColor,
  });

  final bool isLoading;
  final String title;
  final double width, height;
  final VoidCallback onPress;
  final Color textColor, bgColor;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: InkWell(
        borderRadius: BorderRadius.circular(32),
        onTap: onPress,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: bgColor,
          ),
          child: !isLoading
              ? Center(
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: textColor),
                  ),
                )
              : const Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.whiteColor,
                      ),
                      strokeWidth: 2.0,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
