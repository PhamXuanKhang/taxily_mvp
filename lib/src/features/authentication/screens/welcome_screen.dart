import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
import 'package:taxily/src/common_widgets/primary_button.dart';
import 'package:taxily/src/common_widgets/secondary_button.dart';
import 'package:taxily/src/features/authentication/screens/login_screen.dart';
import 'package:taxily/src/features/authentication/screens/onboarding_screen.dart';
import 'package:taxily/src/features/authentication/screens/register_screen.dart';
class WelcomeScreen extends StatelessWidget {
static const routeName = '/welcome';
const WelcomeScreen({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Colors.white,
body: SafeArea(
child: Padding(
padding: const EdgeInsets.all(24.0),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
const Spacer(flex: 2),
const Text(
'Chào mừng đến với\nTaxily',
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 32,
fontWeight: FontWeight.w700,
color: AppColors.textPrimary,
height: 1.2,
),
),
const SizedBox(height: 16),
const Text(
'Quản lý bán hàng, hoá đơn điện tử\nvà thuế dễ dàng.',
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 16,
color: AppColors.textSecondary,
height: 1.5,
),
),
const Spacer(flex: 3),
PrimaryButton(
text: 'Đăng ký',
onPressed: () => Navigator.of(context).pushNamed(RegisterScreen.routeName),
),
const SizedBox(height: 16),
SecondaryButton(
text: 'Đăng nhập',
onPressed: () => Navigator.of(context).pushNamed(LoginScreen.routeName),
),
const SizedBox(height: 16),
TextButton(
onPressed: () => Navigator.of(context).pushNamed(OnboardingScreen.routeName),
child: const Text(
'Xem video hướng dẫn',
style: TextStyle(
color: AppColors.statusPendingText,
fontSize: 16,
fontWeight: FontWeight.w600,
),
),
style: TextButton.styleFrom(
backgroundColor: AppColors.statusPendingBg,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
side: const BorderSide(color: AppColors.warningBorder),
),
padding: const EdgeInsets.symmetric(vertical: 14),
),
),
const Spacer(flex: 2),
Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
TextButton(
onPressed: () {},
child: const Text('Điều khoản dịch vụ', style: TextStyle(color: AppColors.primary)),
),
const Text('|'),
TextButton(
onPressed: () {},
child: const Text('Chính sách bảo mật', style: TextStyle(color: AppColors.primary)),
),
],
),
],
),
),
),
);
}
}