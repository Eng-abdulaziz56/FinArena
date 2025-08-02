import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../core/services/gemini_ai_service.dart';
import 'package:go_router/go_router.dart';

class FloatingPersonalityWidget extends StatefulWidget {
  final String currentPage;
  final Map<String, dynamic> userProgress;

  const FloatingPersonalityWidget({super.key, required this.currentPage, required this.userProgress});

  @override
  State<FloatingPersonalityWidget> createState() => _FloatingPersonalityWidgetState();
}

class _FloatingPersonalityWidgetState extends State<FloatingPersonalityWidget> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _speechController;
  bool _isVisible = true;
  bool _showSpeechBubble = false;
  String _currentSuggestion = '';
  bool _isLoading = false;
  int _suggestionCount = 0;
  static const int _maxSuggestions = 5;
  List<String> _shownResponseTypes = [];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(duration: const Duration(seconds: 3), vsync: this);
    _speechController = AnimationController(duration: const Duration(milliseconds: 500), vsync: this);

    _animationController.repeat();
    _generateInitialSuggestion();

    // // Test available models
    // _testAvailableModels();

    // Show speech bubble periodically
    _startSpeechTimer();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _speechController.dispose();
    super.dispose();
  }

  void _startSpeechTimer() {
    Future.delayed(const Duration(seconds: 30), () {
      if (mounted && _suggestionCount < _maxSuggestions) {
        print('Timer triggered - showing suggestion #${_suggestionCount + 1}');
        setState(() {
          _showSpeechBubble = true;
        });
        _speechController.forward();

        // Generate new suggestion
        _generateInitialSuggestion();

        // Hide speech bubble after 15 seconds
        Future.delayed(const Duration(seconds: 15), () {
          if (mounted) {
            setState(() {
              _showSpeechBubble = false;
            });
            _speechController.reverse();
            _suggestionCount++;
            print('Suggestion count increased to: $_suggestionCount');
            if (_suggestionCount < _maxSuggestions) {
              _startSpeechTimer(); // Restart timer if under limit
            }
          }
        });
      }
    });
  }

  void _generateInitialSuggestion() async {
    print('Generating suggestion #${_suggestionCount + 1}');
    setState(() {
      _isLoading = true;
    });

    try {
      final response = await GeminiAIService.getAIResponse(
        widget.currentPage,
        widget.userProgress,
        null,
        _shownResponseTypes,
      );

      if (mounted) {
        setState(() {
          print('Response: $response');
          _currentSuggestion = response;
          _isLoading = false;
          // Show the first suggestion immediately
          _showSpeechBubble = true;
          _speechController.forward();
          // Track this response type
          _trackResponseType();
        });

        // Hide first suggestion after 8 seconds
        Future.delayed(const Duration(seconds: 15), () {
          if (mounted) {
            setState(() {
              _showSpeechBubble = false;
            });
            _speechController.reverse();
            _suggestionCount++;
            print('First suggestion count increased to: $_suggestionCount');
          }
        });
      }
    } catch (e) {
      print('Error generating initial suggestion: $e');
      if (mounted) {
        setState(() {
          _currentSuggestion = 'مرحباً! كيف يمكنني مساعدتك في رحلتك المالية؟';
          _isLoading = false;
          // Show fallback suggestion immediately
          _showSpeechBubble = true;
          _speechController.forward();
        });

        // Hide fallback suggestion after 8 seconds
        Future.delayed(const Duration(seconds: 8), () {
          if (mounted) {
            setState(() {
              _showSpeechBubble = false;
            });
            _speechController.reverse();
            _suggestionCount++;
            print('Fallback suggestion count increased to: $_suggestionCount');
          }
        });
      }
    }
  }

  void _trackResponseType() {
    // Track response type based on content analysis
    if (_currentSuggestion.contains('رائع') ||
        _currentSuggestion.contains('ممتاز') ||
        _currentSuggestion.contains('تقدم')) {
      _shownResponseTypes.add('feedback');
    } else if (_currentSuggestion.contains('تعلم') ||
        _currentSuggestion.contains('فهم') ||
        _currentSuggestion.contains('أساسيات')) {
      _shownResponseTypes.add('learning');
    } else if (_currentSuggestion.contains('أسهم') ||
        _currentSuggestion.contains('سوق') ||
        _currentSuggestion.contains('شركات')) {
      _shownResponseTypes.add('stocks_suggestions');
    } else if (_currentSuggestion.contains('صناديق') ||
        _currentSuggestion.contains('قروض') ||
        _currentSuggestion.contains('مرابحة')) {
      _shownResponseTypes.add('funds_loans');
    } else {
      // Default based on current page
      if (widget.currentPage == 'rankings' || widget.currentPage == 'home') {
        _shownResponseTypes.add('feedback');
      } else if (widget.currentPage == 'settings') {
        _shownResponseTypes.add('learning');
      } else if (widget.currentPage == 'funds') {
        _shownResponseTypes.add('funds_loans');
      } else {
        _shownResponseTypes.add('learning');
      }
    }
  }

  Future<void> _generateResponse(String userMessage) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final response = await GeminiAIService.getAIResponse(
        widget.currentPage,
        widget.userProgress,
        userMessage,
        _shownResponseTypes,
      );

      if (mounted) {
        setState(() {
          print('Response: $response');
          _currentSuggestion = response;
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error generating response: $e');
      if (mounted) {
        setState(() {
          _currentSuggestion = 'عذراً، حدث خطأ. حاول مرة أخرى.';
          _isLoading = false;
        });
      }
    }
  }

  String _getFallbackResponse() {
    final responses = {
      'home': 'مرحباً! كيف يمكنني مساعدتك في رحلتك المالية اليوم؟',
      'wallet': 'محفظتك تبدو رائعة! هل تريد نصائح لتحسين استثماراتك؟',
      'funds': 'الصناديق خيار ممتاز للاستثمار! هل تريد معرفة المزيد؟',
      'rankings': 'التصنيفات تساعدك في اتخاذ قرارات مدروسة!',
      'murabaha': 'المرابحات خيار إسلامي ممتاز! هل تريد معرفة المزيد؟',
      'settings': 'الإعدادات تساعدك في تخصيص تجربتك!',
    };

    return responses[widget.currentPage] ?? 'مرحباً! كيف يمكنني مساعدتك؟';
  }

  void _onTap() {
    // Navigate to AI chat screen
    context.push('/ai-chat');
  }

  void _sendMessage() {
    // Removed chat functionality
  }

  @override
  Widget build(BuildContext context) {
    if (!_isVisible) {
      return const SizedBox.shrink();
    }

    print('Building FloatingPersonalityWidget for page: ${widget.currentPage}');
    print('Widget visible: $_isVisible, Speech bubble: $_showSpeechBubble');

    return Positioned(
      bottom: 100,
      right: 20,
      child: GestureDetector(
        onTap: _onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Removed Chat Input

            // Speech Bubble
            if (_showSpeechBubble)
              AnimatedBuilder(
                animation: _speechController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _speechController.value,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      constraints: const BoxConstraints(maxWidth: 200),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade600,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4)),
                        ],
                      ),
                      child: Column(
                        children: [
                          if (_isLoading)
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          else
                            Text(
                              _currentSuggestion,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.none,
                              ),
                              textAlign: TextAlign.center,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),

            // AI Personality
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.transparent, // Temporary red background for debugging
                borderRadius: BorderRadius.circular(40),
                border: Border.all(color: Colors.white.withOpacity(0.2), width: 2),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, spreadRadius: 2)],
              ),
              child: ClipRRect(borderRadius: BorderRadius.circular(38), child: _buildPersonalityContent()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPersonalityContent() {
    try {
      return Lottie.asset(
        'assets/data/pers.json',
        controller: _animationController,
        fit: BoxFit.contain,
        repeat: true,
        onLoaded: (composition) {
          print('Lottie animation loaded successfully');
        },
        errorBuilder: (context, error, stackTrace) {
          print('Lottie error: $error');
          return Container(
            color: Colors.blue.shade600,
            child: const Icon(Icons.smart_toy, color: Colors.white, size: 40),
          );
        },
      );
    } catch (e) {
      print('Error loading Lottie: $e');
      return Container(
        color: Colors.blue.shade600,
        child: const Icon(Icons.smart_toy, color: Colors.white, size: 40),
      );
    }
  }

  Widget _buildActionButton(String text, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.none,
          ),
        ),
      ),
    );
  }

  Future<void> _testAvailableModels() async {
    final models = await GeminiAIService.getAvailableModels();
    print('Available models: $models');
  }
}
