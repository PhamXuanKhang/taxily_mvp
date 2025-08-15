import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
import 'package:taxily/src/common_widgets/primary_button.dart';
import 'package:taxily/src/features/authentication/screens/onboarding_screen.dart';

class OtpScreen extends StatelessWidget {
  static const routeName = '/otp';
  const OtpScreen({super.key});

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
                'Xác thực tài khoản',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text.rich(
                TextSpan(
                  style: TextStyle(fontSize: 16, color: AppColors.textSecondary, height: 1.4),
                  children: [
                    TextSpan(text: 'Nhập mã OTP được gửi đến\n'),
                    TextSpan(
                      text: '0123 456 789',
                      style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(6, (index) => _buildOtpBox()),
              ),
              const SizedBox(height: 40),
              const Center(
                child: Text.rich(
                  TextSpan(
                    style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
                    children: [
                      TextSpan(text: 'Không nhận được mã? '),
                      TextSpan(
                        text: 'Gửi lại (59s)',
                        style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              PrimaryButton(
                text: 'Xác thực',
                onPressed: () {},
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text.rich(
                  TextSpan(
                    style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
                    children: [
                      TextSpan(text: 'Sai số điện thoại? '),
                      TextSpan(
                        text: 'Thay đổi',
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

  Widget _buildOtpBox() {
    return SizedBox(
      width: 48,
      height: 48,
      child: TextField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          counterText: '',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.border, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.border, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
        ),
      ),
    );
  }
}