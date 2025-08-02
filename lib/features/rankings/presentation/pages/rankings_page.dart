import 'package:flutter/material.dart';
import '../../../../shared/widgets/base_page_widget.dart';

class RankingsPage extends StatefulWidget {
  const RankingsPage({super.key});

  @override
  State<RankingsPage> createState() => _RankingsPageState();
}

class _RankingsPageState extends State<RankingsPage> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTabBar(),
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: const Text(
        'التصنيفات والجوائز',
        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildTab('المتداولون', 0),
          const SizedBox(width: 8),
          _buildTab('الصناديق', 1),
          const SizedBox(width: 8),
          _buildTab('الإنجازات', 2),
        ],
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    bool isSelected = _selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTabIndex = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF007AFF) : Colors.grey.shade800,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey.shade400,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedTabIndex) {
      case 0:
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(children: [_buildTopPerformers(), const SizedBox(height: 24), _buildRankedList()]),
        );
      case 1:
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(children: [_buildTopFunds(), const SizedBox(height: 24), _buildFundsList()]),
        );
      case 2:
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildWeeklyChallenge(),
              const SizedBox(height: 24),
              _buildAchievementsHeader(),
              const SizedBox(height: 16),
              _buildAchievementsList(),
            ],
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildTopPerformers() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildTopPerformer(
              'فاطمة الزهراني',
              '+25.6%',
              'assets/images/profile1.png',
              2, // Silver - 2nd place
            ),
            _buildTopPerformer(
              'محمد العتيبي',
              '+25.9%',
              'assets/images/profile2.png',
              1, // Gold - 1st place
            ),
            _buildTopPerformer(
              'أحمد القحطاني',
              '+24.8%',
              'assets/images/profile3.png',
              3, // Bronze - 3rd place
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTopPerformer(String name, String percentage, String imagePath, int rank) {
    Color medalColor;
    switch (rank) {
      case 1:
        medalColor = const Color(0xFFFFD700); // Gold
        break;
      case 2:
        medalColor = const Color(0xFFC0C0C0); // Silver
        break;
      case 3:
        medalColor = const Color(0xFFCD7F32); // Bronze
        break;
      default:
        medalColor = Colors.grey.shade600;
    }

    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(color: Colors.yellow.shade700, shape: BoxShape.circle),
              child: Center(child: Icon(Icons.person, size: 40, color: Colors.white)),
            ),
            if (rank <= 3)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: medalColor, shape: BoxShape.circle),
                  child: Icon(Icons.emoji_events, size: 16, color: Colors.white),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          percentage,
          style: const TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildRankedList() {
    return Column(
      children: [
        _buildRankedItem(4, 'سارة المطيري', '+22.1%', '٢٣,٢٠٠ ر.س', '١٢٨,٠٠٠ ر.س'),
        const SizedBox(height: 12),
        _buildRankedItem(5, 'خالد الدوسري', '+21.1%', '٢١,٦٠٠ ر.س', '١٢٤,٠٠٠ ر.س'),
      ],
    );
  }

  Widget _buildRankedItem(int rank, String name, String percentage, String value1, String value2) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: rank <= 3 ? _getRankColor(rank).withOpacity(0.3) : Colors.grey.shade800,
          width: rank <= 3 ? 1.5 : 1,
        ),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          // Rank number with special styling for top 3
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: rank <= 3 ? _getRankColor(rank).withOpacity(0.2) : Colors.grey.shade800,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                '#$rank',
                style: TextStyle(
                  color: rank <= 3 ? _getRankColor(rank) : Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Avatar
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.blue.shade600,
            child: const Icon(Icons.person, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          // User info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  percentage,
                  style: const TextStyle(color: Colors.green, fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(value1, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                    const SizedBox(width: 16),
                    Text(value2, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          // Trophy for top 3
          if (rank <= 3) Icon(Icons.emoji_events, color: _getRankColor(rank), size: 24),
        ],
      ),
    );
  }

  Widget _buildTopFunds() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildTopFund(
              'صندوق النمو السعودي',
              '+18.2%',
              'assets/images/fund1.png',
              2, // Silver - 2nd place
            ),
            _buildTopFund(
              'صندوق الاستثمار الخليجي',
              '+19.8%',
              'assets/images/fund2.png',
              1, // Gold - 1st place
            ),
            _buildTopFund(
              'صندوق التنمية المحلي',
              '+17.5%',
              'assets/images/fund3.png',
              3, // Bronze - 3rd place
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTopFund(String name, String percentage, String imagePath, int rank) {
    Color medalColor;
    switch (rank) {
      case 1:
        medalColor = const Color(0xFFFFD700); // Gold
        break;
      case 2:
        medalColor = const Color(0xFFC0C0C0); // Silver
        break;
      case 3:
        medalColor = const Color(0xFFCD7F32); // Bronze
        break;
      default:
        medalColor = Colors.grey.shade600;
    }

    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(color: Colors.green.shade700, shape: BoxShape.circle),
              child: Center(child: Icon(Icons.account_balance, size: 40, color: Colors.white)),
            ),
            if (rank <= 3)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: medalColor, shape: BoxShape.circle),
                  child: Icon(Icons.emoji_events, size: 16, color: Colors.white),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          percentage,
          style: const TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildFundsList() {
    return Column(
      children: [
        _buildFundItem(4, 'صندوق الاستثمار العربي', '+16.8%', '٥٤,٢٠٠ ر.س', '٢٨٩,٠٠٠ ر.س'),
        const SizedBox(height: 12),
        _buildFundItem(5, 'صندوق النمو الإقليمي', '+15.9%', '٤٨,٦٠٠ ر.س', '٢٧٤,٠٠٠ ر.س'),
      ],
    );
  }

  Widget _buildFundItem(int rank, String name, String percentage, String value1, String value2) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: rank <= 3 ? _getRankColor(rank).withOpacity(0.3) : Colors.grey.shade800,
          width: rank <= 3 ? 1.5 : 1,
        ),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          // Rank number with special styling for top 3
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: rank <= 3 ? _getRankColor(rank).withOpacity(0.2) : Colors.grey.shade800,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                '#$rank',
                style: TextStyle(
                  color: rank <= 3 ? _getRankColor(rank) : Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Fund icon
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.green.shade600,
            child: const Icon(Icons.account_balance, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          // Fund info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  percentage,
                  style: const TextStyle(color: Colors.green, fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(value1, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                    const SizedBox(width: 16),
                    Text(value2, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          // Trophy for top 3
          if (rank <= 3) Icon(Icons.emoji_events, color: _getRankColor(rank), size: 24),
        ],
      ),
    );
  }

  Widget _buildWeeklyChallenge() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade800, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'تحدي الأسبوع',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'حقق أفضل أداء في تداول أسهم قطاع التكنولوجيا',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.flash_on, color: Colors.white, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              // Right side - Rank and participants
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('ترتيبك', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  const Text(
                    '#12',
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  children: [
                    const Text(
                      'الجائزة',
                      style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                    const Text(
                      '1000 نقطة إضافية',
                      style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  const Text('المشاركون', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  const Text(
                    '156',
                    style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Timer button at bottom right
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)),
                child: const Text(
                  'متبقي 3 أيام',
                  style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsHeader() {
    return Container(
      padding: const EdgeInsets.all(0),
      child: const Text(
        'الإنجازات',
        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        textAlign: TextAlign.start,
      ),
    );
  }

  Widget _buildAchievementsList() {
    return Column(
      children: [
        _buildAchievementCard(
          'أول صفقة رابحة',
          'حقق ربحك الأول من التداول',
          'حصلت عليه في 15-01-2024',
          Icons.star_outline,
          Colors.orange,
        ),
        const SizedBox(height: 12),
        _buildAchievementCard(
          'متداول محترف',
          'أكمل 100 صفقة ناجحة',
          'حصلت عليه في 2024-01-20',
          Icons.gps_fixed,
          Colors.blue,
        ),
      ],
    );
  }

  Widget _buildAchievementItem(int rank, String name, String description) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: rank <= 3 ? _getRankColor(rank).withOpacity(0.3) : Colors.grey.shade800,
          width: rank <= 3 ? 1.5 : 1,
        ),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          // Rank number with special styling for top 3
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: rank <= 3 ? _getRankColor(rank).withOpacity(0.2) : Colors.grey.shade800,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                '#$rank',
                style: TextStyle(
                  color: rank <= 3 ? _getRankColor(rank) : Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Achievement icon
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.purple.shade600,
            child: const Icon(Icons.emoji_events, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          // Achievement info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(description, style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
              ],
            ),
          ),
          // Trophy for top 3
          if (rank <= 3) Icon(Icons.emoji_events, color: _getRankColor(rank), size: 24),
        ],
      ),
    );
  }

  Widget _buildAchievementCard(String title, String description, String date, IconData icon, Color iconColor) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green, width: 1),
      ),
      child: Row(
        children: [
          // Achievement icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          // Achievement info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(description, style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
                const SizedBox(height: 4),
                Text(date, style: TextStyle(color: Colors.green, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return const Color(0xFFFFD700); // Gold
      case 2:
        return const Color(0xFFC0C0C0); // Silver
      case 3:
        return const Color(0xFFCD7F32); // Bronze
      default:
        return Colors.grey.shade400;
    }
  }
}
