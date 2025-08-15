import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
import 'package:taxily/src/common_widgets/status_badge.dart';
import 'package:taxily/src/features/invoices/screens/invoice_detail_screen.dart';
class InvoiceListScreen extends StatefulWidget {
  static const routeName = '/invoice_list';
  const InvoiceListScreen({Key? key}) : super(key: key);

@override
  State<InvoiceListScreen> createState() => _InvoiceListScreenState();
}

class _InvoiceListScreenState extends State<InvoiceListScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Row(
            children: [
              if (!_isSearching)
                Expanded(
                  child: Text(
                    'Hóa đơn',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
),
),
                ),
              if (_isSearching)
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Tìm kiếm hóa đơn...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: AppColors.textSecondary),
                    ),
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                    ),
                    autofocus: true,
                  ),
                ),
              IconButton(
                icon: Icon(_isSearching ? Icons.close : Icons.search),
                onPressed: () {
                  setState(() {
                    _isSearching = !_isSearching;
                    if (!_isSearching) {
                      _searchController.clear();
}
                  });
                },
              ),
              IconButton(
                icon: Icon(Icons.filter_list),
                onPressed: () {
                  // Show filter options
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => _buildFilterSheet(),
                  );
                },
              ),
            ],
          ),
        ),
        TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          tabs: const [
            Tab(text: 'Tất cả'),
            Tab(text: 'Đã thanh toán'),
            Tab(text: 'Chưa thanh toán'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildInvoiceList(InvoiceStatusFilter.all),
              _buildInvoiceList(InvoiceStatusFilter.paid),
              _buildInvoiceList(InvoiceStatusFilter.unpaid),
            ],
          ),
        ),
      ],
    );
}

  Widget _buildFilterSheet() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Lọc hóa đơn',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Thời gian',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              _buildFilterChip('Tất cả'),
              _buildFilterChip('Hôm nay'),
              _buildFilterChip('Tuần này'),
              _buildFilterChip('Tháng này'),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Trạng thái',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              _buildFilterChip('Tất cả'),
              _buildFilterChip('Đã thanh toán'),
              _buildFilterChip('Chờ thanh toán'),
              _buildFilterChip('Quá hạn'),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text('Đặt lại'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text('Áp dụng'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return FilterChip(
      label: Text(label),
      selected: false,
      onSelected: (selected) {},
      backgroundColor: Colors.white,
      selectedColor: AppColors.primary.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: AppColors.border),
      ),
      labelStyle: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 12,
      ),
    );
  }

  Widget _buildInvoiceList(InvoiceStatusFilter filter) {
    // Sample data for demonstration
    final List<Map<String, dynamic>> invoices = [
      {
        'number': 'INV-2024-001',
        'customer': 'Công ty TNHH ABC',
        'status': InvoiceStatus.paid,
        'date': '15/03/2024',
        'dueDate': '30/03/2024',
        'amount': '2,450,000₫',
      },
      {
        'number': 'INV-2024-002',
        'customer': 'Cửa hàng XYZ',
        'status': InvoiceStatus.pending,
        'date': '12/03/2024',
        'dueDate': '27/03/2024',
        'amount': '1,200,000₫',
      },
      {
        'number': 'INV-2024-003',
        'customer': 'Doanh nghiệp DEF',
        'status': InvoiceStatus.overdue,
        'date': '01/03/2024',
        'dueDate': '16/03/2024',
        'amount': '850,000₫',
      },
      {
        'number': 'INV-2024-004',
        'customer': 'Khách hàng cá nhân',
        'status': InvoiceStatus.paid,
        'date': '28/02/2024',
        'dueDate': '15/03/2024',
        'amount': '500,000₫',
      },
    ];

    // Filter invoices based on selected tab
    List<Map<String, dynamic>> filteredInvoices = [];
    if (filter == InvoiceStatusFilter.all) {
      filteredInvoices = invoices;
    } else if (filter == InvoiceStatusFilter.paid) {
      filteredInvoices = invoices.where((inv) => inv['status'] == InvoiceStatus.paid).toList();
    } else {
      filteredInvoices = invoices.where((inv) =>
        inv['status'] == InvoiceStatus.pending || inv['status'] == InvoiceStatus.overdue
      ).toList();
    }

    return filteredInvoices.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filteredInvoices.length,
            itemBuilder: (context, index) {
              final invoice = filteredInvoices[index];
              return _InvoiceCard(
                number: invoice['number'],
                customer: invoice['customer'],
                status: invoice['status'],
                date: invoice['date'],
                dueDate: invoice['dueDate'],
                amount: invoice['amount'],
                onTap: () => Navigator.of(context).pushNamed(InvoiceDetailScreen.routeName),
              );
            },
          );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long,
            size: 80,
            color: AppColors.border,
          ),
          const SizedBox(height: 16),
          Text(
            'Không có hóa đơn nào',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tạo hóa đơn mới bằng cách nhấn nút + bên dưới',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

enum InvoiceStatusFilter { all, paid, unpaid }

class _InvoiceCard extends StatelessWidget {
  final String number, customer, date, dueDate, amount;
  final InvoiceStatus status;
  final VoidCallback onTap;

  const _InvoiceCard({
    required this.number,
    required this.customer,
    required this.status,
    required this.date,
    required this.dueDate,
    required this.amount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        number,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        customer,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  StatusBadge(status: status),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: 14,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Ngày tạo: $date',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.event,
                            size: 14,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Hạn thanh toán: $dueDate',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    amount,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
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

