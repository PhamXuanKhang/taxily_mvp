import 'package:flutter/material.dart';
import 'package:taxily/src/features/authentication/screens/forgot_password_screen.dart';
import 'package:taxily/src/features/authentication/screens/login_screen.dart';
import 'package:taxily/src/features/authentication/screens/onboarding_screen.dart';
import 'package:taxily/src/features/authentication/screens/otp_screen.dart';
import 'package:taxily/src/features/authentication/screens/register_screen.dart';
import 'package:taxily/src/features/authentication/screens/welcome_screen.dart';
import 'package:taxily/src/features/dashboard/screens/main_screen.dart';
import 'package:taxily/src/features/invoices/screens/create_invoice_screen.dart';
import 'package:taxily/src/features/invoices/screens/invoice_detail_screen.dart';
import 'package:taxily/src/features/settings/screens/settings_screen.dart';
class AppRouter {
static Route<dynamic> onGenerateRoute(RouteSettings settings) {
// Dùng cho việc truyền arguments sau này
// final args = settings.arguments;
switch (settings.name) {
case WelcomeScreen.routeName:
return MaterialPageRoute(builder: (_) => const WelcomeScreen());
case OnboardingScreen.routeName:
return MaterialPageRoute(builder: (_) => const OnboardingScreen());
case RegisterScreen.routeName:
return MaterialPageRoute(builder: (_) => const RegisterScreen());
case LoginScreen.routeName:
return MaterialPageRoute(builder: (_) => const LoginScreen());
case OtpScreen.routeName:
return MaterialPageRoute(builder: (_) => const OtpScreen());
case ForgotPasswordScreen.routeName:
return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
case MainScreen.routeName:
return MaterialPageRoute(builder: (_) => const MainScreen());
case InvoiceDetailScreen.routeName:
return MaterialPageRoute(builder: (_) => const InvoiceDetailScreen());
case CreateInvoiceScreen.routeName:
return MaterialPageRoute(builder: (_) => const CreateInvoiceScreen());
case SettingsScreen.routeName:
return MaterialPageRoute(builder: (_) => const SettingsScreen());
default:
return MaterialPageRoute(
builder: (_) => Scaffold(
body: Center(
child: Text('Không tìm thấy trang: ${settings.name}'),
),
),
);
}
}
}