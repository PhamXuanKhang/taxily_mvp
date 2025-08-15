import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
import 'package:taxily/src/features/dashboard/screens/home_screen.dart';
import 'package:taxily/src/features/invoices/screens/invoice_list_screen.dart';
import 'package:taxily/src/features/reports/screens/report_screen.dart';
import 'package:taxily/src/features/account/screens/account_screen.dart';
import 'package:taxily/src/features/invoices/screens/create_invoice_screen.dart';
class MainScreen extends StatefulWidget {
static const routeName = '/main';
  const MainScreen({Key? key}) : super(key: key);

@override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const InvoiceListScreen(),
    const ReportScreen(),
    const AccountScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
Widget build(BuildContext context) {
return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: _screens,
),
),
      floatingActionButton: _selectedIndex == 1 // Only show on Invoice screen
          ? FloatingActionButton(
              onPressed: () => Navigator.of(context).pushNamed(CreateInvoiceScreen.routeName),
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Trang chủ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long),
            label: 'Hóa đơn',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            activeIcon: Icon(Icons.bar_chart),
            label: 'Báo cáo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Tài khoản',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 8.0,
        selectedFontSize: 12,
        unselectedFontSize: 12,
      ),
);
}
}