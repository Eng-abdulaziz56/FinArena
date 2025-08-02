import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/bloc/theme_bloc.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const FinancialEducationApp());
}

class FinancialEducationApp extends StatelessWidget {
  const FinancialEducationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeBloc>(
          create: (context) => ThemeBloc()..add(ThemeLoaded()),
        ),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          if (state is ThemeLoadedState) {
            return MaterialApp.router(
              title: 'Financial Education',
              theme: state.theme,
              routerConfig: AppRouter.router,
              debugShowCheckedModeBanner: false,
              // Set RTL direction for Arabic support
              builder: (context, child) {
                return Directionality(
                  textDirection: TextDirection.rtl,
                  child: child!,
                );
              },
            );
          }
          
          // Show loading screen while theme is being loaded
          return MaterialApp(
            title: 'Financial Education',
            theme: AppTheme.lightTheme,
            builder: (context, child) {
              return Directionality(
                textDirection: TextDirection.rtl,
                child: child!,
              );
            },
            home: const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          );
        },
      ),
    );
  }
}
