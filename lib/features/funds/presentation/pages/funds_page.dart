import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/base_page_widget.dart';

class FundsPage extends StatefulWidget {
  const FundsPage({super.key});

  @override
  State<FundsPage> createState() => _FundsPageState();
}

class _FundsPageState extends State<FundsPage> {
  int _selectedTabIndex = 0;
  int _selectedPeriodIndex = 0;
  double _interestRate = 5.0;
  int _selectedRequestTabIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'كل الطلبات';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              _buildLoanRequestSection(),
              _buildLoanRequestsSection(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              context.canPop() ? IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ) : const SizedBox.shrink(),
              const SizedBox(width: 8),
              const Text(
                'الصناديق',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_outlined, color: Colors.white),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.settings_outlined, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLoanRequestSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.darkSurfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade800, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Tabs
          Row(
            children: [
              _buildHeaderTab('إقراض', _selectedTabIndex == 0, () {
                setState(() {
                  _selectedTabIndex = 0;
                });
              }),
              const SizedBox(width: 12),
              _buildHeaderTab('اقتراض', _selectedTabIndex == 1, () {
                setState(() {
                  _selectedTabIndex = 1;
                });
              }),
            ],
          ),
          const SizedBox(height: 24),

          // Friend Selection
          _buildInputField(
            'حدد صديق',
            'احمد ( الدرجة الائتمان : 85)',
            Icons.person,
          ),
          const SizedBox(height: 16),

          // Loan Amount
          _buildInputField(
            'مبلغ القرض',
            '1000',
            Icons.attach_money,
            suffix: 'SAR',
          ),
          const SizedBox(height: 16),

          // Repayment Period
          Text(
            'فترة السداد',
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          _buildPeriodSelector(),
          const SizedBox(height: 16),

          // Interest Rate
          Text(
            'سعر الفائدة %',
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          _buildInterestRateSlider(),
          const SizedBox(height: 24),

          // Loan Summary
          _buildLoanSummary(),
          const SizedBox(height: 24),

          // Send Request Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.financialBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'ارسال طلب القرض',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderTab(String title, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.financialBlue : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppTheme.financialBlue : Colors.grey.shade600,
            width: 1,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey.shade400,
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(String label, String value, IconData icon, {String? suffix}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade800, width: 1),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.grey.shade400, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
              if (suffix != null) ...[
                Text(
                  suffix,
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 14,
                  ),
                ),
              ],
              Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade400),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPeriodSelector() {
    final periods = ['7 أيام', '15 يوم', '30 يوم', 'مخصص'];
    return Row(
      children: periods.asMap().entries.map((entry) {
        final index = entry.key;
        final period = entry.value;
        final isSelected = _selectedPeriodIndex == index;
        
        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedPeriodIndex = index;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.financialBlue : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected ? AppTheme.financialBlue : Colors.grey.shade600,
                  width: 1,
                ),
              ),
              child: Text(
                period,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey.shade400,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildInterestRateSlider() {
    return Column(
      children: [
        Slider(
          value: _interestRate,
          min: 1.0,
          max: 10.0,
          divisions: 18,
          activeColor: AppTheme.financialBlue,
          inactiveColor: Colors.grey.shade700,
          onChanged: (value) {
            setState(() {
              _interestRate = value;
            });
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '1%',
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 12,
              ),
            ),
            Text(
              '${_interestRate.toStringAsFixed(1)}%',
              style: TextStyle(
                color: AppTheme.financialBlue,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '10%',
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLoanSummary() {
    final amount = 1000.0;
    final interest = (amount * _interestRate / 100);
    final total = amount + interest;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.financialBlue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.financialBlue.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          _buildSummaryRow('المبلغ :', '${amount.toInt()} ريال'),
          const SizedBox(height: 8),
          _buildSummaryRow('الفائدة :', '${interest.toInt()} ريال'),
          const SizedBox(height: 8),
          _buildSummaryRow('الاجمالي :', '${total.toInt()} ريال', isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: isTotal ? AppTheme.financialBlue : Colors.white,
            fontSize: 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildLoanRequestsSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Navigation Tabs
          Row(
            children: [
              _buildRequestTab('الطلبات المتسلمة', 0),
              const SizedBox(width: 16),
              _buildRequestTab('الطلبات المرسلة', 1),
              const SizedBox(width: 16),
              _buildRequestTab('تاريخ القروض', 2),
            ],
          ),
          const SizedBox(height: 16),

          // Search and Filter
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade800, width: 1),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey.shade400, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                          decoration: InputDecoration(
                            hintText: 'البحث في الطلبات...',
                            hintStyle: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 14,
                            ),
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            focusedErrorBorder: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            counterText: '',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () => _showFilterDropdown(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade800, width: 1),
                  ),
                  child: Row(
                    children: [
                      Text(
                        _selectedFilter,
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade400, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Content based on selected tab
          _buildTabContent(),
        ],
      ),
    );
  }

  Widget _buildRequestTab(String title, int index) {
    final isSelected = _selectedRequestTabIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRequestTabIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? AppTheme.financialBlue : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? AppTheme.financialBlue : Colors.grey.shade400,
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedRequestTabIndex) {
      case 0:
        return _buildReceivedRequests();
      case 1:
        return _buildSentRequests();
      case 2:
        return _buildLoanHistory();
      default:
        return _buildReceivedRequests();
    }
  }

  Widget _buildReceivedRequests() {
    return Column(
      children: [
        _buildLoanRequestCard(
          'الطلب رقم #225',
          'فيصل',
          90,
          800,
          7,
          5.0,
          status: 'pending',
        ),
        const SizedBox(height: 12),
        _buildLoanRequestCard(
          'الطلب رقم #224',
          'محمد',
          95,
          1200,
          60,
          3.0,
          status: 'accepted',
        ),
      ],
    );
  }

  Widget _buildSentRequests() {
    return Column(
      children: [
        _buildLoanRequestCard(
          'الطلب رقم #230',
          'علي',
          88,
          500,
          15,
          4.5,
          status: 'pending',
          isSent: true,
        ),
        const SizedBox(height: 12),
        _buildLoanRequestCard(
          'الطلب رقم #229',
          'سارة',
          92,
          1500,
          30,
          6.0,
          status: 'accepted',
          isSent: true,
        ),
        const SizedBox(height: 12),
        _buildLoanRequestCard(
          'الطلب رقم #228',
          'خالد',
          85,
          750,
          7,
          5.5,
          status: 'rejected',
          isSent: true,
        ),
      ],
    );
  }

  Widget _buildLoanHistory() {
    return Column(
      children: [
        _buildHistoryCard(
          'الطلب رقم #200',
          'أحمد',
          90,
          1000,
          30,
          5.0,
          'completed',
          '2024-01-15',
        ),
        const SizedBox(height: 12),
        _buildHistoryCard(
          'الطلب رقم #199',
          'فاطمة',
          95,
          800,
          15,
          4.0,
          'completed',
          '2024-01-10',
        ),
        const SizedBox(height: 12),
        _buildHistoryCard(
          'الطلب رقم #198',
          'عمر',
          87,
          1200,
          60,
          6.5,
          'completed',
          '2024-01-05',
        ),
      ],
    );
  }

  void _showFilterDropdown(BuildContext context) {
    final filters = [
      'كل الطلبات',
      'الطلبات المعلقة',
      'الطلبات المقبولة',
      'الطلبات المرفوضة',
      'الطلبات المكتملة',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E1E),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade600,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'اختر الفلتر',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...filters.map((filter) => ListTile(
              title: Text(
                filter,
                style: TextStyle(
                  color: _selectedFilter == filter ? AppTheme.financialBlue : Colors.white,
                  fontWeight: _selectedFilter == filter ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              onTap: () {
                setState(() {
                  _selectedFilter = filter;
                });
                Navigator.pop(context);
              },
            )),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildLoanRequestCard(
    String requestNumber,
    String fromName,
    int creditScore,
    double amount,
    int days,
    double interestRate, {
    String status = 'pending',
    bool isSent = false,
  }) {
    final interest = (amount * interestRate / 100);
    final isAccepted = status == 'accepted';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkSurfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade800, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                requestNumber,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (isAccepted)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.financialGreen.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'مقبول',
                    style: TextStyle(
                      color: AppTheme.financialGreen,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          _buildRequestDetail('من :', '$fromName ( درجة الائتمان ($creditScore))'),
          const SizedBox(height: 8),
          _buildRequestDetail('المبلغ :', '${amount.toInt()} ريال'),
          const SizedBox(height: 8),
          _buildRequestDetail('الفترة :', '$days ايام'),
          const SizedBox(height: 8),
          _buildRequestDetail('نسبة الفائدة :', '$interestRate% ( ${interest.toInt()} ريال)'),
          const SizedBox(height: 16),
          if (!isAccepted)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.financialGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'قبول',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.financialRed,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'رفض',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            )
          else
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.financialBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'عرض التفاصيل',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRequestDetail(String label, String value) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 14,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryCard(
    String requestNumber,
    String fromName,
    int creditScore,
    double amount,
    int days,
    double interestRate,
    String status,
    String date,
  ) {
    final interest = (amount * interestRate / 100);
    final total = amount + interest;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkSurfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade800, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                requestNumber,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.financialGreen.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'مكتمل',
                  style: TextStyle(
                    color: AppTheme.financialGreen,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildRequestDetail('من :', '$fromName ( درجة الائتمان ($creditScore))'),
          const SizedBox(height: 8),
          _buildRequestDetail('المبلغ :', '${amount.toInt()} ريال'),
          const SizedBox(height: 8),
          _buildRequestDetail('الفترة :', '$days ايام'),
          const SizedBox(height: 8),
          _buildRequestDetail('نسبة الفائدة :', '$interestRate% ( ${interest.toInt()} ريال)'),
          const SizedBox(height: 8),
          _buildRequestDetail('المجموع :', '${total.toInt()} ريال'),
          const SizedBox(height: 8),
          _buildRequestDetail('تاريخ الإكمال :', date),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.financialBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'عرض التفاصيل',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
} 