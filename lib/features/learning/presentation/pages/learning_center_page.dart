import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class LearningCenterPage extends StatefulWidget {
  const LearningCenterPage({super.key});

  @override
  State<LearningCenterPage> createState() => _LearningCenterPageState();
}

class _LearningCenterPageState extends State<LearningCenterPage> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              _buildTipOfTheDay(),
              _buildWeeklyChallenge(),
              _buildLearningTabs(),
              _buildTradingBasics(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'مركز التعلم',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildTipOfTheDay() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppTheme.financialBlue, borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.menu_book, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 12),
              const Text(
                'نصيحة اليوم',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'لا تضع كل أموالك في سهم واحد. التنويع هو المفتاح لتقليل المخاطر وزيادة فرص النجاح في الاستثمار.',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              // Navigate to risk management
            },
            child: const Text(
              'إدارة المخاطر',
              style: TextStyle(color: AppTheme.financialBlue, fontSize: 14, decoration: TextDecoration.underline),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyChallenge() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkSurfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.financialOrange, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppTheme.financialOrange, borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.flash_on, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 12),
              const Text(
                'تحدي الأسبوع',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'أكمل 3 دروس في التحليل الفني واربح 500 نقطة',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '500 نقطة',
                style: TextStyle(color: AppTheme.financialOrange, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: 0.33, // 1 of 3
            backgroundColor: Colors.grey.shade700,
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.financialBlue),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('1 من 3', style: TextStyle(color: Colors.white, fontSize: 12)),
              Text('متبقي 4 أيام', style: TextStyle(color: AppTheme.financialRed, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLearningTabs() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: _buildTab('مسارات التعلم', _selectedTabIndex == 0, () {
              setState(() {
                _selectedTabIndex = 0;
              });
            }),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildTab('دروس مميزة', _selectedTabIndex == 1, () {
              setState(() {
                _selectedTabIndex = 1;
              });
            }),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildTab('المصطلحات', _selectedTabIndex == 2, () {
              setState(() {
                _selectedTabIndex = 2;
              });
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String title, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.financialBlue : AppTheme.darkSurfaceColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isSelected ? AppTheme.financialBlue : Colors.grey.shade800, width: 1),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTradingBasics() {
    if (_selectedTabIndex == 1) {
      // Show featured lessons when "دروس مميزة" tab is selected
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: const Text(
              'الدروس المميزة',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          _buildFeaturedLessonCard(
            'ما هي البورصة؟',
            '5 دقائق',
            '4.8',
            true,
            'أساسيات',
            Icons.play_arrow,
            AppTheme.financialBlue,
          ),
          const SizedBox(height: 12),
          _buildFeaturedLessonCard(
            'كيفية قراءة الرسوم البيانية',
            '8 دقائق',
            '4.9',
            true,
            'تحليل فني',
            Icons.flash_on,
            AppTheme.financialOrange,
          ),
          const SizedBox(height: 12),
          _buildFeaturedLessonCard(
            'استراتيجية البيع والشراء',
            '12 دقيقة',
            '4.7',
            false,
            'استراتيجيات',
            Icons.play_arrow,
            AppTheme.financialBlue,
          ),
        ],
      );
    } else if (_selectedTabIndex == 2) {
      // Show financial terms when "المصطلحات" tab is selected
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: const Text(
              'مصطلحات مالية',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          _buildFinancialTermCard('السيولة', 'قدرة الأصل على التحول إلى نقد بسرعة دون تأثير كبير على السعر'),
          const SizedBox(height: 12),
          _buildFinancialTermCard('التذبذب', 'مقياس لمدى تغير أسعار الأصل المالي خلال فترة زمنية معينة'),
          const SizedBox(height: 12),
          _buildFinancialTermCard(' العائد على الاستثمار', 'نسبة الربح أو الخسارة من الاستثمار مقارنة بالمبلغ المستثمر'),
        ],
      );
    } else if (_selectedTabIndex == 0) {
      // Show learning paths when "مسارات التعلم" tab is selected
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLearningPathCard(
            'التحليل المالي',
            'تعلم كيفية تحليل الأسهم والشركات',
            '40%',
            '5 من 12 دروس',
            0.4,
            Icons.bar_chart,
            AppTheme.financialBlue,
          ),
          const SizedBox(height: 12),
          _buildLearningPathCard(
            'استراتيجيات التداول',
            'اكتشف استراتيجيات التداول المختلفة',
            '20%',
            '2 من 10 دروس',
            0.2,
            Icons.trending_up,
            AppTheme.financialOrange,
          ),
          const SizedBox(height: 12),
          _buildLearningPathCard(
            'إدارة المحفظة',
            'تعلم كيفية بناء وإدارة محفظة استثمارية متوازنة',
            '0%',
            '0 من 6 دروس',
            0.0,
            Icons.schedule,
            Colors.purple,
          ),
        ],
      );
    } else {
      // Show original content for other tabs
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: AppTheme.financialBlue, borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.menu_book, color: Colors.white, size: 16),
                ),
                const SizedBox(width: 12),
                const Text(
                  'أساسيات التداول',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'تعلم المفاهيم الأساسية للأسواق المالية والتداول',
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '75%',
                  style: TextStyle(color: AppTheme.financialBlue, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const Text('6 من 8 دروس', style: TextStyle(color: Colors.white, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: 0.75,
              backgroundColor: Colors.grey.shade700,
              valueColor: AlwaysStoppedAnimation<Color>(AppTheme.financialBlue),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildFeaturedLessonCard(
    String title,
    String duration,
    String rating,
    bool isCompleted,
    String category,
    IconData icon,
    Color iconColor,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
            children: [
              // Category icon and text
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: iconColor, borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 8),
              Text(category, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
              const Spacer(),
              // Completion status
              if (isCompleted)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: AppTheme.financialGreen, borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.check, color: Colors.white, size: 16),
                ),
            ],
          ),
          const SizedBox(height: 12),
          // Lesson title
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          // Duration and rating
          Row(
            children: [
              Text(duration, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
              const SizedBox(width: 16),
              Row(
                children: [
                  Icon(Icons.star, color: AppTheme.financialOrange, size: 14),
                  const SizedBox(width: 4),
                  Text(rating, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFinancialTermCard(String term, String definition) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkSurfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade800, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            term,
            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(definition, style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildLearningPathCard(
    String title,
    String description,
    String progressPercentage,
    String progressText,
    double progressValue,
    IconData icon,
    Color iconColor,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                progressPercentage,
                style: TextStyle(
                  color: AppTheme.financialBlue,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                progressText,
                style: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progressValue,
            backgroundColor: Colors.grey.shade700,
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.financialBlue),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                // Navigate to learning path
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.financialBlue,
                side: BorderSide(color: AppTheme.financialBlue, width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'متابعة التعلم',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
