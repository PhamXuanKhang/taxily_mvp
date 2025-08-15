import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
import 'package:taxily/src/common_widgets/custom_text_form_field.dart';
import 'package:taxily/src/common_widgets/primary_button.dart';

class ForgotPasswordScreen extends StatelessWidget {
  static const routeName = '/forgot_password';
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      resizeToAvoidBottomInset: true, // Di chuyển vào Scaffold
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Quên mật khẩu',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Nhập email để nhận liên kết đặt lại mật khẩu',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 32),
              const CustomTextFormField(
                label: 'Email',
                hintText: 'example@email.com',
                helperText: 'Chúng tôi sẽ gửi liên kết đặt lại mật khẩu đến email này',
              ),
              const SizedBox(height: 32),
              PrimaryButton(
                text: 'Gửi liên kết',
                onPressed: () {},
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text.rich(
                  TextSpan(
                    style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
                    children: [
                      TextSpan(text: 'Nhớ mật khẩu? '),
                      TextSpan(
                        text: 'Đăng nhập',
                        style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
            ], // Thêm dấu đóng ngoặc vuông
          ),
        ),
      ),
    );
  }
}