import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
class HomeScreen extends StatelessWidget {
static const routeName = '/home';
const HomeScreen({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
body: SafeArea(
child: SingleChildScrollView(
padding: const EdgeInsets.all(24.0),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
_buildHeader(),
const SizedBox(height: 24),
_buildStatsGrid(),
const SizedBox(height: 24),
_buildWarningBanner(),
const SizedBox(height: 24),
const Text(
'Truy cập nhanh',
style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
),
const SizedBox(height: 16),
_buildQuickAccessGrid(context),
],
),
),
),
);
}
Widget _buildHeader() {
return Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
const Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'Xin chào, Nguyễn Văn A',
style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
),
SizedBox(height: 4),
Text(
'Hôm nay là ngày 15/03/2024',
style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
),
],
),
const CircleAvatar(
radius: 20,
backgroundColor: AppColors.primary,
child: Text('A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
),
],
);
}
Widget _buildStatsGrid() {
return GridView.count(
crossAxisCount: 2,
shrinkWrap: true,
physics: const NeverScrollableScrollPhysics(),
crossAxisSpacing: 16,
mainAxisSpacing: 16,
childAspectRatio: 1.5,
children: const [
_StatCard(value: '2,450,000₫', label: 'Doanh thu tháng này'),
_StatCard(value: '245,000₫', label: 'Thuế phải nộp'),
_StatCard(value: '15', label: 'Hóa đơn chưa thanh toán'),
_StatCard(value: '3 ngày', label: 'Đến hạn nộp thuế'),
],
);
}
Widget _buildWarningBanner() {
return Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: AppColors.warningBg,
borderRadius: BorderRadius.circular(12),
border: Border.all(color: AppColors.warningBorder),
),
child: const Row(
children: [
Icon(Icons.warning_amber_rounded, color: AppColors.warningText),
SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'Nhắc nhở quan trọng',
style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.warningText),
),
SizedBox(height: 4),
Text(
'Bạn có 3 hóa đơn sắp đến hạn thanh toán. Hãy kiểm tra và xử lý kịp thời.',
style: TextStyle(color: AppColors.warningText, fontSize: 14, height: 1.4),
),
],
),
),
],
),
);
}
Widget _buildQuickAccessGrid(BuildContext context) {
return GridView.count(
crossAxisCount: 2,
shrinkWrap: true,
physics: const NeverScrollableScrollPhysics(),
crossAxisSpacing: 12,
mainAxisSpacing: 12,
childAspectRatio: 1.2,
children: [
_QuickAccessCard(
icon: Icons.receipt_long_rounded,
title: 'Tạo hóa đơn',
subtitle: 'Tạo hóa đơn mới',
onTap: () {},
),
_QuickAccessCard(
icon: Icons.bar_chart_rounded,
title: 'Báo cáo thuế',
subtitle: 'Xem báo cáo',
onTap: () {},
),
_QuickAccessCard(
icon: Icons.people_alt_rounded,
title: 'Khách hàng',
subtitle: 'Quản lý khách hàng',
onTap: () {},
),
_QuickAccessCard(
icon: Icons.settings_rounded,
title: 'Cài đặt',
subtitle: 'Cấu hình hệ thống',
onTap: () {},
),
],
);
}
}
class _StatCard extends StatelessWidget {
final String value;
final String label;
const _StatCard({required this.value, required this.label});
@override
Widget build(BuildContext context) {
return Container(
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(12),
boxShadow: [
BoxShadow(
color: Colors.black.withOpacity(0.05),
blurRadius: 8,
offset: const Offset(0, 2),
),
],
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(
value,
style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
),
const SizedBox(height: 4),
Text(
label,
style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
),
],
),
);
}
}
class _QuickAccessCard extends StatelessWidget {
final IconData icon;
final String title;
final String subtitle;
final VoidCallback onTap;
const _QuickAccessCard({
required this.icon,
required this.title,
required this.subtitle,
required this.onTap,
});
@override
Widget build(BuildContext context) {
return Card(
elevation: 0,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
color: Colors.white,
child: InkWell(
onTap: onTap,
borderRadius: BorderRadius.circular(12),
child: Padding(
padding: const EdgeInsets.all(20.0),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Container(
width: 48,
height: 48,
decoration: BoxDecoration(
color: AppColors.lightBlueBackground,
borderRadius: BorderRadius.circular(12),
),
child: Icon(icon, color: AppColors.primary, size: 24),
),
const Spacer(),
Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
const SizedBox(height: 4),
Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
],
),
),
),
);
}
}

