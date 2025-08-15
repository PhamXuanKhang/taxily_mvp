import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
import 'package:taxily/src/common_widgets/secondary_button.dart';

class ReportScreen extends StatelessWidget {
  static const routeName = '/reports';
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Báo cáo thuế'),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildFilterSection(),
            const SizedBox(height: 24),
            _buildOverviewCard(),
            const SizedBox(height: 16),
            _buildTaxDetailCard(),
            const SizedBox(height: 16),
            _buildDeadlineCard(),
            const SizedBox(height: 24),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterSection() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border, width: 2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Tháng 3/2024', style: TextStyle(fontSize: 16)),
                Icon(Icons.arrow_drop_down, color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: const Text('Tạo báo cáo', style: TextStyle(fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget _buildOverviewCard() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tổng quan tháng 3/2024',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            const Row(
              children: [
                Expanded(child: _InfoColumn(title: 'TỔNG DOANH THU', value: '2,450,000₫')),
                Expanded(child: _InfoColumn(title: 'THUẾ GTGT', value: '245,000₫')),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Expanded(child: _InfoColumn(title: 'THUẾ TNDN', value: '490,000₫')),
                Expanded(
                  child: _InfoColumn(
                    title: 'TỔNG THUẾ',
                    value: '735,000₫',
                    valueColor: AppColors.statusOverdueText,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaxDetailCard() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Chi tiết thuế', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            const _TaxDetailRow(
              title: 'Thuế GTGT (10%)',
              amount: '245,000₫',
              subtitle: 'Doanh thu chịu thuế: 2,450,000₫',
            ),
            const Divider(height: 24),
            const _TaxDetailRow(
              title: 'Thuế TNDN (20%)',
              amount: '490,000₫',
              subtitle: 'Lợi nhuận chịu thuế: 2,450,000₫',
            ),
            const Divider(height: 24, thickness: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Tổng thuế phải nộp:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.statusOverdueText,
                  ),
                ),
                Text(
                  '735,000₫',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.statusOverdueText,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeadlineCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.warningBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.warningBorder),
      ),
      child: Row(
        children: [
          Icon(Icons.alarm, color: AppColors.warningText),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hạn nộp thuế',
                  style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.warningText),
                ),
                const SizedBox(height: 4),
                Text.rich(
                  TextSpan(
                    style: TextStyle(color: AppColors.warningText, fontSize: 14, height: 1.4),
                    children: [
                      const TextSpan(text: 'Hạn nộp thuế tháng 3/2024: '),
                      const TextSpan(text: '20/04/2024', style: TextStyle(fontWeight: FontWeight.bold)),
                      const TextSpan(text: '\nCòn lại: 3 ngày'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(child: SecondaryButton(text: 'Xuất PDF', onPressed: () {})),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.statusPaidText,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Nộp thuế online', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    );
  }
}

class _InfoColumn extends StatelessWidget {
  final String title;
  final String value;
  final Color? valueColor;
  const _InfoColumn({required this.title, required this.value, this.valueColor});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: valueColor ?? AppColors.textPrimary),
        ),
      ],
    );
  }
}

class _TaxDetailRow extends StatelessWidget {
  final String title, amount, subtitle;
  const _TaxDetailRow({required this.title, required this.amount, required this.subtitle});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            Text(amount, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 4),
        Text(subtitle, style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
      ],
    );
  }
}

