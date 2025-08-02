import 'package:flutter/material.dart';
import 'floating_personality_widget.dart';

class BasePageWithAI extends StatelessWidget {
  final Widget child;
  final String currentPage;
  final Map<String, dynamic> userProgress;

  const BasePageWithAI({
    super.key,
    required this.child,
    required this.currentPage,
    required this.userProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main content
        child,
        
        // AI Personality overlay
        FloatingPersonalityWidget(
          currentPage: currentPage,
          userProgress: userProgress,
        ),
      ],
    );
  }
} 