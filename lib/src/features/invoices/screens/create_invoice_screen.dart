import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
import 'package:taxily/src/common_widgets/custom_text_form_field.dart';
import 'package:taxily/src/common_widgets/primary_button.dart';
import 'package:taxily/src/common_widgets/secondary_button.dart';

class CreateInvoiceScreen extends StatelessWidget {
  static const routeName = '/create-invoice';
  const CreateInvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tạo hóa đơn mới'),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Lưu nháp',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            CustomTextFormField(
              label: 'Khách hàng *',
              hintText: 'Chọn hoặc thêm khách hàng mới',
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: CustomTextFormField(
                    label: 'Ngày tạo',
                    hintText: '2024-03-15',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomTextFormField(
                    label: 'Hạn thanh toán',
                    hintText: '2024-03-30',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildItemsSection(),
            const SizedBox(height: 20),
            _buildTotalSection(),
            const SizedBox(height: 20),
            CustomTextFormField(
              label: 'Ghi chú',
              hintText: 'Thêm ghi chú cho hóa đơn (tùy chọn)',
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    text: 'Hủy',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: PrimaryButton(
                    text: 'Tạo hóa đơn',
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsSection() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Sản phẩm/Dịch vụ',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.add_circle,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                // Dashed border is complex, using solid for simplicity
                border: Border.all(
                  color: AppColors.border,
                  width: 2,
                  style: BorderStyle.solid,
                ),
              ),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 32,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Nhấn + để thêm sản phẩm/dịch vụ',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalSection() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tổng kết', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            SizedBox(height: 16),
            _TotalRow(label: 'Tạm tính:', value: '0₫'),
            SizedBox(height: 8),
            _TotalRow(label: 'VAT (10%):', value: '0₫'),
            SizedBox(height: 8),
            _TotalRow(label: 'Giảm giá:', value: '0₫'),
            Divider(height: 24),
            _TotalRow(label: 'Tổng cộng:', value: '0₫', isBold: true),
          ],
        ),
      ),
    );
  }
}

// Re-using the _TotalRow from InvoiceDetailScreen for consistency
class _TotalRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  const _TotalRow({required this.label, required this.value, this.isBold = false});

  @override
  Widget build(BuildContext context) {
    final TextStyle style = isBold
        ? const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black)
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
