import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mvvm_template/core/components/app_button.dart';
import 'package:mvvm_template/core/components/input_field.dart';
import 'package:mvvm_template/core/utils/utils.dart';
import 'package:mvvm_template/core/utils/validators.dart';
import 'package:mvvm_template/view_models/controller/auth/login_controller.dart';

class LoginScreen extends GetView<LoginController> {
  LoginScreen({super.key});
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formkey,
          child: Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
              InputField(
                controller: controller.emailController,
                focusNode: controller.emailFocusNode,
                validator: Validators.email,
                label: 'Email address',
                hint: 'you@example.com',
                onFieldSubmitted: (value) {
                  if (value.isNotEmpty) {
                    Utils.fieldFocusChange(
                      context,
                      controller.emailFocusNode,
                      controller.passwordFocusNode,
                    );
                  }
                },
              ),
              const SizedBox(height: 20),
              InputField(
                controller: controller.passwordController,
                focusNode: controller.passwordFocusNode,
                label: 'Password',
                hint: '•••••••••',
              ),
              const SizedBox(height: 20),
              Obx(
                () => AppButton(
                  title: "Sign In",
                  isLoading: controller.loading.value,
                  onPress: () {
                    if (_formkey.currentState!.validate()) {
                      controller.loginApi();
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
