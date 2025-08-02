import 'package:flutter/material.dart';
import 'floating_personality_widget.dart';

class BasePageWidget extends StatelessWidget {
  final Widget child;
  final bool showFloatingWidget;
  final String currentPage;
  final Map<String, dynamic> userProgress;

  const BasePageWidget({
    super.key,
    required this.child,
    this.showFloatingWidget = true,
    required this.currentPage,
    required this.userProgress,
  });

  @override
  Widget build(BuildContext context) {
    print('BasePageWidget building for page: $currentPage, showFloatingWidget: $showFloatingWidget');
    
    return Stack(
      children: [
        child,
        if (showFloatingWidget) 
          FloatingPersonalityWidget(
            currentPage: currentPage,
            userProgress: userProgress,
          ),
      ],
    );
  }
} 