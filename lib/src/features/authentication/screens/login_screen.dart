import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
import 'package:taxily/src/common_widgets/custom_text_form_field.dart';
import 'package:taxily/src/common_widgets/primary_button.dart';
import 'package:taxily/src/features/authentication/screens/register_screen.dart';
import 'package:taxily/src/features/dashboard/screens/main_screen.dart';

class LoginScreen extends StatelessWidget {
static const routeName = '/login';
  const LoginScreen({Key? key}) : super(key: key);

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
'Đăng nhập',
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 24,
fontWeight: FontWeight.w700,
color: AppColors.textPrimary,
),
),
const SizedBox(height: 8),
const Text(
'Chào mừng bạn quay trở lại',
textAlign: TextAlign.center,
style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
),
const SizedBox(height: 32),
const CustomTextFormField(
label: 'Email hoặc số điện thoại',
hintText: 'example@email.com',
),
const SizedBox(height: 20),
const CustomTextFormField(
label: 'Mật khẩu',
hintText: 'Nhập mật khẩu',
obscureText: true,
),
const SizedBox(height: 16),
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Row(
children: [
SizedBox(
height: 24,
width: 24,
child: Checkbox(value: false, onChanged: (val) {}),
),
const SizedBox(width: 8),
const Text('Ghi nhớ đăng nhập', style: TextStyle(fontSize: 14)),
],
),
TextButton(
onPressed: () {},
                  child: const Text(
                    'Quên mật khẩu ?',
                    style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
),
),
],
),
            const SizedBox(height: 24),
            PrimaryButton(
              text: 'Đăng nhập',
              onPressed: () {
                Navigator.of(context).pushReplacementNamed(MainScreen.routeName);
              },
),
            const SizedBox(height: 24),
            const Row(
              children: [
                Expanded(child: Divider()),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text('Hoặc', style: TextStyle(color: AppColors.textSecondary)),
),
                Expanded(child: Divider()),
              ],
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              icon: Text('G', style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.bold, fontSize: 18)),
              label: const Text('Đăng nhập với Google', style: TextStyle(color: AppColors.textTertiary, fontWeight: FontWeight.w600)),
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                side: const BorderSide(color: AppColors.border, width: 2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
                  children: [
                    const TextSpan(text: 'Chưa có tài khoản? '),
                    TextSpan(
                      text: 'Đăng ký ngay',
                      style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => Navigator.of(context).pushReplacementNamed(RegisterScreen.routeName),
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