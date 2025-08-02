import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class GeminiAIService {
  static final Map<String, String> _responseCache = {};
  static final Map<String, DateTime> _cacheTimestamps = {};
  static const Duration _cacheExpiry = Duration(minutes: 5);

  static Future<List<String>> getAvailableModels() async {
    try {
      final response = await http.get(
        Uri.parse('https://api.openai.com/v1/models'),
        headers: {'Authorization': 'Bearer ${ApiConfig.openaiApiKey}'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final models = (data['data'] as List).map((model) => model['id'] as String).toList();
        print('Available models: $models');
        return models;
      } else {
        print('Error getting models: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error getting models: $e');
      return [];
    }
  }

  static Future<String> getAIResponse(
    String currentPage,
    Map<String, dynamic> userProgress,
    String? userMessage,
    List<String> shownResponseTypes,
  ) async {
    // Create cache key that includes suggestion count for variety
    final suggestionCount = shownResponseTypes.length;
    final cacheKey = '${currentPage}_${userMessage ?? 'default'}_$suggestionCount';

    // Check cache first
    if (_responseCache.containsKey(cacheKey)) {
      final cacheTime = _cacheTimestamps[cacheKey];
      if (cacheTime != null && DateTime.now().difference(cacheTime).inMinutes < 5) {
        print('Using cached response for suggestion $suggestionCount');
        return _responseCache[cacheKey]!;
      }
    }

    print('Making new ChatGPT API call for suggestion $suggestionCount');

    try {
      final response = await _callChatGPTAPI(currentPage, userProgress, userMessage, shownResponseTypes);
      if (response.isNotEmpty) {
        _responseCache[cacheKey] = response;
        _cacheTimestamps[cacheKey] = DateTime.now();
        print('Cached ChatGPT response: $response');
        return response;
      } else {
        print('ChatGPT returned empty response, using fallback');
        return _getFallbackResponse(currentPage);
      }
    } catch (e) {
      print('ChatGPT API error: $e');
      return _getFallbackResponse(currentPage);
    }
  }

  static Future<String> getChatResponse(
    String currentPage,
    Map<String, dynamic> userProgress,
    String userMessage,
    List<Map<String, String>> chatHistory,
  ) async {
    // Create cache key for chat
    final cacheKey = 'chat_${currentPage}_${userMessage.hashCode}';

    // Check cache first
    if (_responseCache.containsKey(cacheKey)) {
      final cacheTime = _cacheTimestamps[cacheKey];
      if (cacheTime != null && DateTime.now().difference(cacheTime).inMinutes < 5) {
        print('Using cached chat response');
        return _responseCache[cacheKey]!;
      }
    }

    print('Making new ChatGPT chat API call');

    try {
      final response = await _callChatGPTChatAPI(currentPage, userProgress, userMessage, chatHistory);
      if (response.isNotEmpty) {
        _responseCache[cacheKey] = response;
        _cacheTimestamps[cacheKey] = DateTime.now();
        print('Cached ChatGPT chat response: $response');
        return response;
      } else {
        print('ChatGPT chat returned empty response, using fallback');
        return _getChatFallbackResponse(userMessage);
      }
    } catch (e) {
      print('ChatGPT chat API error: $e');
      return _getChatFallbackResponse(userMessage);
    }
  }

  static String _buildPrompt(
    String currentPage,
    Map<String, dynamic> userProgress,
    String? userMessage,
    List<String> shownResponseTypes,
  ) {
    // Define the 4 specific response types in order
    final List<String> responseTypes = ['feedback', 'learning', 'stocks_suggestions', 'funds_loans'];

    // Determine which response type to show based on how many have been shown
    String responseType = '';
    if (shownResponseTypes.isEmpty) {
      responseType = 'feedback';
    } else if (shownResponseTypes.length == 1) {
      responseType = 'learning';
    } else if (shownResponseTypes.length == 2) {
      responseType = 'stocks_suggestions';
    } else {
      responseType = 'funds_loans';
    }

    String promptType = '';
    String specificInstruction = '';

    switch (responseType) {
      case 'feedback':
        promptType = 'ملاحظة إيجابية وتقييم للتقدم';
        specificInstruction =
            'ركز على إنجازات المستخدم المحددة مثل عدد الدروس المكتملة والنقاط المكتسبة. امدح تقدمه بطريقة محددة ومشجعة.';
        break;
      case 'learning':
        promptType = 'نصيحة تعليمية جديدة';
        specificInstruction = 'قدم نصيحة تعليمية عملية ومحددة حول التخطيط المالي أو فهم الاستثمار أو إدارة المخاطر.';
        break;
      case 'stocks_suggestions':
        promptType = 'اقتراحات للأسهم والاستثمار';
        specificInstruction =
            'قدم نصيحة محددة حول الاستثمار في الأسهم، مثل أنواع الشركات أو استراتيجيات الاستثمار أو التحليل المالي.';
        break;
      case 'funds_loans':
        promptType = 'نصائح للصناديق والقروض';
        specificInstruction =
            'قدم نصيحة محددة حول الصناديق الاستثمارية أو القروض الإسلامية أو التمويل، مع التركيز على الخيارات الآمنة.';
        break;
    }

    return '''
أنت مساعد ذكي في تطبيق تعليم مالي. المستخدم حالياً في صفحة: $currentPage

تقدم المستخدم:
- الدروس المكتملة: ${userProgress['completedLessons']}
- النقاط المكتسبة: ${userProgress['points']}
- المستوى الحالي: ${userProgress['level']}
- الأيام النشطة: ${userProgress['activeDays']}

المطلوب: اكتب $promptType قصير ومفيد (أقل من 50 كلمة)

التعليمات المحددة: $specificInstruction

أجب باللغة العربية فقط، واجعل الرد:
- مختلف تماماً عن الردود السابقة
- محدد وعملي
- يتناسب مع السياق الحالي
- لا يكرر نفس الكلمات أو العبارات

اجابتك لا يجب ان تكون اكثر من 25 كلمة

''';
  }

  static String _buildChatPrompt(
    String currentPage,
    Map<String, dynamic> userProgress,
    String userMessage,
    List<Map<String, String>> chatHistory,
  ) {
    // Build conversation history
    String conversationHistory = '';
    for (var message in chatHistory) {
      final role = message['type'] == 'user' ? 'المستخدم' : 'المساعد';
      conversationHistory += '$role: ${message['message']}\n';
    }

    return '''
أنت مساعد ذكي متخصص في السوق السعودي (تداول) والاستثمارات المالية. تجيب باللغة العربية فقط.

معلومات المستخدم:
- الصفحة الحالية: $currentPage
- الدروس المكتملة: ${userProgress['completedLessons']}
- النقاط: ${userProgress['points']}
- المستوى: ${userProgress['level']}

المحادثة السابقة:
$conversationHistory

المستخدم: $userMessage

أجب بطريقة مفيدة ومحددة حول:
- السوق السعودي (تداول)
- الأسهم السعودية
- الصناديق الاستثمارية
- القروض والتمويل الإسلامي
- النصائح المالية العملية

اجعل إجابتك:
- قصيرة ومفيدة (أقل من 100 كلمة)
- عملية ومحددة
- باللغة العربية فقط
- تتعلق بالسوق السعودي
''';
  }

  static String _getFallbackResponse(String currentPage) {
    final responses = {
      'feedback': [
        'ممتاز! أكملت 12 درساً - هذا إنجاز رائع! 🌟',
        'تقدمك في التعلم المالي مذهل، استمر على هذا النحو! 📈',
        '12 درساً مكتملة! أنت على الطريق الصحيح للنجاح المالي 💪',
        'أداؤك في التطبيق يعكس فهمك العميق للمفاهيم المالية ✨',
        'تهانينا! تقدمك اليومي يظهر التزامك بالتعلم المالي 🎯',
      ],
      'learning': [
        'ابدأ بإنشاء ميزانية شهرية قبل أي استثمار 📊',
        'تعلم الفرق بين الأصول والخصوم أساس النجاح المالي 💡',
        'افهم مفهوم القيمة الزمنية للنقود قبل الاستثمار ⏰',
        'تعلم قراءة القوائم المالية للشركات قبل شراء الأسهم 📈',
        'التنويع في الاستثمارات يقلل المخاطر بنسبة 60% 🎯',
      ],
      'stocks_suggestions': [
        'ابحث عن الشركات ذات الأرباح المستقرة والنمو المستمر 📊',
        'استثمر في قطاعات متنوعة: التكنولوجيا، الصحة، الطاقة 🔍',
        'راقب مؤشر P/E للأسهم - القيم المنخفضة أفضل للشراء 📈',
        'ابدأ بالاستثمار في صناديق المؤشرات قبل الأسهم الفردية 🎯',
        'تعلم التحليل الفني: الدعم والمقاومة أساس التداول 💡',
      ],
      'funds_loans': [
        'الصناديق المتنوعة توزع المخاطر على 50+ شركة مختلفة 📊',
        'قارن رسوم الصناديق - الفروق الصغيرة تؤثر على الأرباح 💰',
        'المرابحة الإسلامية بديل آمن للقروض التقليدية 🕌',
        'افهم شروط القروض: الفائدة، المدة، الضمانات 📋',
        'الصناديق الحكومية أقل خطورة من الصناديق الخاصة 🎯',
      ],
    };

    // Determine which response type to show based on current page context
    String responseType = 'feedback'; // default
    if (currentPage == 'rankings' || currentPage == 'home') {
      responseType = 'feedback';
    } else if (currentPage == 'settings' || currentPage == 'home') {
      responseType = 'learning';
    } else if (currentPage == 'rankings' || currentPage == 'funds') {
      responseType = 'stocks_suggestions';
    } else if (currentPage == 'funds' || currentPage == 'murabaha') {
      responseType = 'funds_loans';
    }

    final pageResponses = responses[responseType] ?? responses['feedback']!;
    final randomIndex = DateTime.now().millisecondsSinceEpoch % pageResponses.length;
    return pageResponses[randomIndex];
  }

  static String _getChatFallbackResponse(String userMessage) {
    final responses = [
      'السوق السعودي (تداول) من أكبر الأسواق في المنطقة. ابدأ بدراسة الشركات الكبرى مثل أرامكو والبنوك.',
      'الصناديق الاستثمارية في السعودية متنوعة. ابحث عن الصناديق المتنوعة التي تستثمر في عدة قطاعات.',
      'القروض الإسلامية مثل المرابحة متوفرة في البنوك السعودية. قارن الشروط قبل الاقتراض.',
      'الأسهم السعودية تتأثر بالأسعار العالمية. تعلم التحليل الأساسي قبل الاستثمار.',
      'تداول منصة آمنة للاستثمار في الأسهم السعودية. ابدأ بكميات صغيرة للتعلم.',
    ];

    final randomIndex = DateTime.now().millisecondsSinceEpoch % responses.length;
    return responses[randomIndex];
  }

  static Future<String> _callChatGPTAPI(
    String currentPage,
    Map<String, dynamic> userProgress,
    String? userMessage,
    List<String> shownResponseTypes,
  ) async {
    if (ApiConfig.openaiApiKey == 'YOUR_OPENAI_API_KEY') {
      print('OpenAI API key not configured, skipping');
      return '';
    }

    final prompt = _buildPrompt(currentPage, userProgress, userMessage, shownResponseTypes);

    final response = await http.post(
      Uri.parse(ApiConfig.openaiBaseUrl),
      headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer ${ApiConfig.openaiApiKey}'},
      body: jsonEncode({
        'model': ApiConfig.openaiModel,
        'messages': [
          {'role': 'user', 'content': prompt},
        ],
        'temperature': ApiConfig.temperature,
        'max_tokens': ApiConfig.maxOutputTokens,
      }),
    );

    print('ChatGPT response status: ${response.statusCode}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final responseText = data['choices'][0]['message']['content'];
      print('ChatGPT response: $responseText');
      return responseText;
    } else {
      print('ChatGPT API error: ${response.statusCode} - ${response.body}');
      return '';
    }
  }

  static Future<String> _callChatGPTChatAPI(
    String currentPage,
    Map<String, dynamic> userProgress,
    String userMessage,
    List<Map<String, String>> chatHistory,
  ) async {
    if (ApiConfig.openaiApiKey == 'YOUR_OPENAI_API_KEY') {
      print('OpenAI API key not configured, skipping');
      return '';
    }

    final prompt = _buildChatPrompt(currentPage, userProgress, userMessage, chatHistory);

    final response = await http.post(
      Uri.parse(ApiConfig.openaiBaseUrl),
      headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer ${ApiConfig.openaiApiKey}'},
      body: jsonEncode({
        'model': ApiConfig.openaiModel,
        'messages': [
          {'role': 'user', 'content': prompt},
        ],
        'temperature': ApiConfig.temperature,
        'max_tokens': ApiConfig.maxOutputTokens,
      }),
    );

    print('ChatGPT chat response status: ${response.statusCode}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final responseText = data['choices'][0]['message']['content'];
      print('ChatGPT chat response: $responseText');
      return responseText;
    } else {
      print('ChatGPT chat API error: ${response.statusCode} - ${response.body}');
      return '';
    }
  }
}
