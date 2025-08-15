import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
enum InvoiceStatus { paid, pending, overdue }
class StatusBadge extends StatelessWidget {
final InvoiceStatus status;
const StatusBadge({super.key, required this.status});
@override
Widget build(BuildContext context) {
String text;
Color bgColor;
Color textColor;
switch (status) {
case InvoiceStatus.paid:
text = 'Đã thanh toán';
bgColor = AppColors.statusPaidBg;
textColor = AppColors.statusPaidText;
break;
case InvoiceStatus.pending:
text = 'Chờ thanh toán';
bgColor = AppColors.statusPendingBg;
textColor = AppColors.statusPendingText;
break;
case InvoiceStatus.overdue:
text = 'Quá hạn';
bgColor = AppColors.statusOverdueBg;
textColor = AppColors.statusOverdueText;
break;
}
return Container(
padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
decoration: BoxDecoration(
color: bgColor,
borderRadius: BorderRadius.circular(6),
),
child: Text(
text,
style: TextStyle(
fontSize: 12,
fontWeight: FontWeight.w600,
color: textColor,
),
),
);
}
}