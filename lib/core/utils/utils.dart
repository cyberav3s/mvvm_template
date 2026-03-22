import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:mvvm_template/core/colors/app_colors.dart';

class Utils {
  static void fieldFocusChange(
    BuildContext context,
    FocusNode current,
    FocusNode nextFocus,
  ) {
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  static void toastMessage(String message) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: AppColors.backgroundColor,
      textColor: AppColors.textColor,
    );
  }

  static void snackBar(String title, String message) {
    Get.snackbar(
      title,
      message,
      icon: Icon(Icons.info_outline, color: AppColors.whiteColor),
      colorText: AppColors.whiteColor,
      backgroundColor: AppColors.dangerColor,
      snackPosition: SnackPosition.BOTTOM,
      borderRadius: 0,
      margin: EdgeInsets.all(0),
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    );
  }

  static void dialog(String title, String message) {
    Get.dialog(
      CupertinoAlertDialog(
        title: Row(
          children: [
            const Icon(Icons.signal_wifi_off_outlined),
            Container(
              margin: const EdgeInsets.only(left: 5),
              child: Text(title),
            ),
          ],
        ),
        content: Text(message),
      ),
      barrierDismissible: true,
    );
  }
}
