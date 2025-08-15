import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
import 'package:taxily/src/common_widgets/custom_text_form_field.dart';
import 'package:taxily/src/common_widgets/primary_button.dart';
import 'package:taxily/src/features/authentication/screens/login_screen.dart';
import 'package:taxily/src/features/authentication/screens/otp_screen.dart';

class RegisterScreen extends StatelessWidget {
  static const routeName = '/register';
  const RegisterScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Tạo tài khoản',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Điền thông tin để bắt đầu sử dụng Taxily',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 32),
            const CustomTextFormField(
              label: 'Họ và tên *',
              hintText: 'Nhập họ và tên',
            ),
            const SizedBox(height: 20),
            const CustomTextFormField(
              label: 'Email *',
              hintText: 'example@email.com',
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),
            const CustomTextFormField(
              label: 'Số điện thoại *',
              hintText: '0123 456 789',
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 20),
            const CustomTextFormField(
              label: 'Mật khẩu *',
              hintText: 'Tối thiểu 8 ký tự',
              obscureText: true,
              helperText: 'Mật khẩu phải có ít nhất 8 ký tự, bao gồm chữ hoa, chữ thường và số',
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 24,
                  width: 24,
                  child: Checkbox(value: true, onChanged: (val) {}),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 14, color: AppColors.textTertiary, height: 1.4),
                      children: [
                        const TextSpan(text: 'Tôi đồng ý với '),
                        TextSpan(
                          text: 'Điều khoản dịch vụ',
                          style: const TextStyle(color: AppColors.primary),
                          recognizer: TapGestureRecognizer()..onTap = () {},
                        ),
                        const TextSpan(text: ' và '),
                        TextSpan(
                          text: 'Chính sách bảo mật',
                          style: const TextStyle(color: AppColors.primary),
                          recognizer: TapGestureRecognizer()..onTap = () {},
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              text: 'Tạo tài khoản',
              onPressed: () => Navigator.of(context).pushReplacementNamed(OtpScreen.routeName),
),
            const SizedBox(height: 20),
            Center(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
                  children: [
                    const TextSpan(text: 'Đã có tài khoản? '),
                    TextSpan(
                      text: 'Đăng nhập',
                      style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => Navigator.of(context).pushReplacementNamed(LoginScreen.routeName),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
);
}
}