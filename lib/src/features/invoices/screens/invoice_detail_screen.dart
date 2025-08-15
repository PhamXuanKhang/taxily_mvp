import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
import 'package:taxily/src/common_widgets/secondary_button.dart';
import 'package:taxily/src/common_widgets/status_badge.dart';

class InvoiceDetailScreen extends StatelessWidget {
  static const routeName = '/invoice-detail';

  const InvoiceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('INV-2024-003'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSummaryCard(),
            const SizedBox(height: 16),
            _buildCustomerCard(),
            const SizedBox(height: 16),
            _buildItemsCard(),
            const SizedBox(height: 24),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Remove const in case StatusBadge isn't const-constructible
                StatusBadge(status: InvoiceStatus.paid),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '2,450,000₫',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Đã bao gồm VAT',
                      style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(height: 32),
            Row(
              children: const [
                Expanded(child: _InfoColumn(title: 'NGÀY TẠO', value: '15/03/2024')),
                Expanded(child: _InfoColumn(title: 'HẠN THANH TOÁN', value: '30/03/2024')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerCard() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: const Padding(
        padding: EdgeInsets.all(20.0),
        child: _InfoColumn(
          title: 'KHÁCH HÀNG',
          value: 'Công ty TNHH ABC',
          details:
              '123 Đường Nguyễn Văn Linh, Quận 7, TP.HCM\nĐiện thoại: 0123 456 789\nEmail: contact@abc.com',
        ),
      ),
    );
  }

  Widget _buildItemsCard() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Chi tiết sản phẩm/dịch vụ',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            const _ItemRow(
              title: 'Dịch vụ tư vấn thuế',
              subtitle: 'Số lượng: 1 × 2,000,000₫',
              amount: '2,000,000₫',
            ),
            const Divider(height: 24),
            const _ItemRow(
              title: 'Phí xử lý hồ sơ',
              subtitle: 'Số lượng: 1 × 200,000₫',
              amount: '200,000₫',
            ),
            const Divider(height: 24, thickness: 2),
            const _TotalRow(label: 'Tạm tính:', value: '2,200,000₫'),
            const SizedBox(height: 8),
            const _TotalRow(label: 'VAT (10%):', value: '220,000₫'),
            const SizedBox(height: 8),
            const _TotalRow(label: 'Giảm giá:', value: '0₫'),
            const Divider(height: 24),
            const _TotalRow(label: 'Tổng cộng:', value: '2,450,000₫', isBold: true),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(child: SecondaryButton(text: 'Tải PDF', onPressed: () {})),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text('Gửi email', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    );
  }
}

class _InfoColumn extends StatelessWidget {
  final String title;
  final String value;
  final String? details;

  const _InfoColumn({required this.title, required this.value, this.details});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
        if (details != null) ...[
          const SizedBox(height: 4),
          Text(
            details!,
            style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.4),
          ),
        ]
      ],
    );
  }
}

class _ItemRow extends StatelessWidget {
  final String title, subtitle, amount;

  const _ItemRow({required this.title, required this.subtitle, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
        Text(amount, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _TotalRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _TotalRow({required this.label, required this.value, this.isBold = false});

  @override
  Widget build(BuildContext context) {
    final TextStyle style = isBold
        ? TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary)
        : TextStyle(color: AppColors.textSecondary);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(value, style: style.copyWith(color: AppColors.textPrimary)),
      ],
    );
  }
}
