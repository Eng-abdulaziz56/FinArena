import 'package:financial_education_flutter/features/funds/presentation/pages/funds_listing_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/bloc/theme_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../wallet/presentation/pages/wallet_page.dart';
import '../../../funds/presentation/pages/funds_page.dart';
import '../../../rankings/presentation/pages/rankings_page.dart';
import '../../../../shared/widgets/base_page_widget.dart';
import '../../../learning/presentation/pages/learning_center_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedMarketFilterIndex = 0;
  int _selectedCategoryIndex = 0;
  int _selectedNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Mock user progress data - in real app this would come from a service
    final userProgress = {
      'completedLessons': 12,
      'totalLessons': 25,
      'currentStreak': 5,
      'totalPoints': 850,
      'lastActivePage': _getCurrentPageName(),
      'learningPath': 'beginner',
      'preferredTopics': ['investing', 'budgeting', 'saving'],
    };

    return BasePageWidget(
      currentPage: _getCurrentPageName(),
      userProgress: userProgress,
      child: Scaffold(
        backgroundColor: const Color(0xFF121212),
        body: BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) {
            return SafeArea(child: _buildCurrentPage());
          },
        ),
        bottomNavigationBar: _buildBottomNavigationBar(context),
      ),
    );
  }

  String _getCurrentPageName() {
    switch (_selectedNavIndex) {
      case 0:
        return 'home';
      case 1:
        return 'wallet';
      case 2:
        return 'rankings';
      case 3:
        return 'learning';
      case 4:
        return 'funds';
      default:
        return 'home';
    }
  }

  Widget _buildCurrentPage() {
    switch (_selectedNavIndex) {
      case 0:
        return SingleChildScrollView(
          child: Column(
            children: [
              _buildQuickActionsSection(context),
              _buildMarketSummarySection(context),
              _buildExploreSection(context),
            ],
          ),
        );
      case 1:
        return const WalletPage();
      case 2:
        return const RankingsPage();
      case 3:
        return const LearningCenterPage();
      case 4:
        return const FundsListingPage();
      default:
        return SingleChildScrollView(
          child: Column(
            children: [
              _buildQuickActionsSection(context),
              _buildMarketSummarySection(context),
              _buildExploreSection(context),
            ],
          ),
        );
    }
  }

  Widget _buildQuickActionsSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'الإجراءات السريعة',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildQuickActionCard('شراء', Icons.trending_up, AppTheme.financialGreen, () {}),
              _buildQuickActionCard('بيع', Icons.trending_down, AppTheme.financialRed, () {}),
              _buildQuickActionCard('تحليل', Icons.analytics, AppTheme.financialBlue, () {}),
              _buildQuickActionCard('متابعة', Icons.visibility, AppTheme.financialPurple, () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard(String title, IconData icon, Color color, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: AppTheme.darkSurfaceColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade800, width: 1),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMarketSummarySection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with title and view all button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'ملخص السوق',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 16),
                label: const Text('عرض الكل', style: TextStyle(color: Colors.white, fontSize: 14)),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Filter tabs
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterTab('الأكثر ارتفاعاً', _selectedMarketFilterIndex == 0, () {
                  setState(() {
                    _selectedMarketFilterIndex = 0;
                  });
                }),
                const SizedBox(width: 8),
                _buildFilterTab('الأكثر انخفاضاً', _selectedMarketFilterIndex == 1, () {
                  setState(() {
                    _selectedMarketFilterIndex = 1;
                  });
                }),
                const SizedBox(width: 8),
                _buildFilterTab('الأكثر نشاطاً بالكمية', _selectedMarketFilterIndex == 2, () {
                  setState(() {
                    _selectedMarketFilterIndex = 2;
                  });
                }),
                const SizedBox(width: 8),
                _buildFilterTab('الأكثر نشاطاً بالقيمة', _selectedMarketFilterIndex == 3, () {
                  setState(() {
                    _selectedMarketFilterIndex = 3;
                  });
                }),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Stock cards
          SizedBox(
            height: 130,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildStockCard(
                  'يقين للبتروكيماويات',
                  '23.96',
                  '+0.19 (+0.8%)',
                  true,
                  'Y',
                  null,
                  AppTheme.financialGreen,
                ),
                const SizedBox(width: 12),
                _buildStockCard(
                  'الأول هونج كونج',
                  '12.32',
                  '+0.01 (+0.08%)',
                  true,
                  'A',
                  '9411',
                  AppTheme.financialBlue,
                ),
                const SizedBox(width: 12),
                _buildStockCard('تايم', '79.6', '0 (0%)', false, 'T', '9642', AppTheme.financialOrange),
                const SizedBox(width: 12),
                _buildStockCard('هوية', '12.7', '0 (0%)', false, 'H', '9641', AppTheme.financialPurple),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTab(String title, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.grey.shade800,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _buildStockCard(
    String name,
    String value,
    String change,
    bool isPositive,
    String icon,
    String? id,
    Color logoColor,
  ) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.darkBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade800, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(color: logoColor, borderRadius: BorderRadius.circular(16)),
                child: Center(
                  child: Text(
                    icon,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ),
              ),
              if (id != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: Colors.grey.shade700, borderRadius: BorderRadius.circular(8)),
                  child: Text(id, style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(change, style: TextStyle(color: isPositive ? Colors.green : Colors.white, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildExploreSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header with title and view all button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'استكشف',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 16),
                label: const Text('عرض الكل', style: TextStyle(color: Colors.white, fontSize: 14)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Category tabs
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              _buildCategoryTab('الكل', _selectedCategoryIndex == 0, () {
                setState(() {
                  _selectedCategoryIndex = 0;
                });
              }),
              const SizedBox(width: 8),
              _buildCategoryTab('الشائع', _selectedCategoryIndex == 1, () {
                setState(() {
                  _selectedCategoryIndex = 1;
                });
              }),
              const SizedBox(width: 8),
              _buildCategoryTab('الأسهم الشرعية', _selectedCategoryIndex == 2, () {
                setState(() {
                  _selectedCategoryIndex = 2;
                });
              }),
              const SizedBox(width: 8),
              _buildCategoryTab('صناديق المؤشرات', _selectedCategoryIndex == 3, () {
                setState(() {
                  _selectedCategoryIndex = 3;
                });
              }),
              const SizedBox(width: 8),
              _buildCategoryTab('تاسي', _selectedCategoryIndex == 4, () {
                setState(() {
                  _selectedCategoryIndex = 4;
                });
              }),
              const SizedBox(width: 8),
              _buildCategoryTab('نمو', _selectedCategoryIndex == 5, () {
                setState(() {
                  _selectedCategoryIndex = 5;
                });
              }),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Company list
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 4,
          separatorBuilder: (context, index) => Divider(color: Colors.grey.shade700, height: 1, thickness: 1),
          itemBuilder: (context, index) {
            switch (index) {
              case 0:
                return _buildCompanyItem(
                  'نسيج',
                  'شركة نسيج للتجارة الدولية',
                  '103.5',
                  '0 (0%)',
                  'N',
                  AppTheme.financialGreen,
                );
              case 1:
                return _buildCompanyItem('سيرا', 'مجموعة سيرا القابضة', '26.44', '0 (0%)', 'S', AppTheme.financialBlue);
              case 2:
                return _buildCompanyItem(
                  'مهارة',
                  'شركة مهارة للموارد البشرية',
                  '4.69',
                  '0 (0%)',
                  'M',
                  AppTheme.financialOrange,
                );
              case 3:
                return _buildCompanyItem('شركة أخرى', 'وصف الشركة', '12.04', '0 (0%)', 'C', AppTheme.financialPurple);
              default:
                return const SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }

  Widget _buildCategoryTab(String title, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.grey.shade800,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildCompanyItem(String name, String subtitle, String value, String change, String icon, Color logoColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppTheme.darkBackgroundColor),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: logoColor, borderRadius: BorderRadius.circular(24)),
            child: Center(
              child: Text(
                icon,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(change, style: const TextStyle(color: Colors.white, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E1E),
        border: Border(top: BorderSide(color: Colors.grey, width: 0.5)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.show_chart, 'الأسهم', _selectedNavIndex == 0, () {
                setState(() {
                  _selectedNavIndex = 0;
                });
              }),
              _buildNavItem(Icons.account_balance_wallet, 'المحفظة', _selectedNavIndex == 1, () {
                setState(() {
                  _selectedNavIndex = 1;
                });
              }),
              _buildNavItem(Icons.grid_view, 'التعلم', _selectedNavIndex == 3, () {
                setState(() {
                  _selectedNavIndex = 3;
                });
              }),
              _buildNavItem(Icons.emoji_events, 'التصنيفات', _selectedNavIndex == 2, () {
                setState(() {
                  _selectedNavIndex = 2;
                });
              }),

              _buildNavItem(Icons.folder, 'الصناديق', _selectedNavIndex == 4, () {
                setState(() {
                  _selectedNavIndex = 4;
                });
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? AppTheme.financialGreen : Colors.grey.shade600, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? AppTheme.financialGreen : Colors.grey.shade600,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
