import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mvvm_template/core/colors/app_colors.dart';
import 'package:mvvm_template/core/components/app_button.dart';

class InternetExceptionWidget extends StatelessWidget {
  const InternetExceptionWidget({super.key, required this.onPress});

  final VoidCallback onPress;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            CupertinoIcons.wifi_exclamationmark,
            color: AppColors.dangerColor,
            size: 40,
          ),
          const SizedBox(height: 20),
          Text(
            'internet_exception'.tr,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          AppButton(title: "Retry", onPress: onPress)
        ],
      ),
    );
  }
}
