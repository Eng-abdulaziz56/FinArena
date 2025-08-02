import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/bloc/theme_bloc.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/custom_card.dart';
import '../../../../shared/widgets/base_page_widget.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          if (state is ThemeLoadedState) {
            return _buildSettingsContent(context, state);
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildSettingsContent(BuildContext context, ThemeLoadedState state) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CustomCardWithHeader(
          title: 'Appearance',
          child: Column(
            children: [
              ListTile(
                leading: Icon(
                  state.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(
                  state.isDarkMode ? 'Dark Mode' : 'Light Mode',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: Text(
                  state.isDarkMode 
                      ? 'Switch to light theme' 
                      : 'Switch to dark theme',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                trailing: Switch(
                  value: state.isDarkMode,
                  onChanged: (value) {
                    context.read<ThemeBloc>().add(ThemeChanged(value));
                  },
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        CustomCardWithHeader(
          title: 'Account',
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Profile'),
                subtitle: const Text('Manage your account information'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to profile page
                },
              ),
              ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text('Notifications'),
                subtitle: const Text('Configure notification preferences'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to notifications settings
                },
              ),
              ListTile(
                leading: const Icon(Icons.security),
                title: const Text('Privacy & Security'),
                subtitle: const Text('Manage your privacy settings'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to privacy settings
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        CustomCardWithHeader(
          title: 'Learning',
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.school),
                title: const Text('Learning Preferences'),
                subtitle: const Text('Customize your learning experience'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to learning preferences
                },
              ),
              ListTile(
                leading: const Icon(Icons.quiz),
                title: const Text('Quiz Settings'),
                subtitle: const Text('Configure quiz preferences'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to quiz settings
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        CustomCardWithHeader(
          title: 'Support',
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.help),
                title: const Text('Help & FAQ'),
                subtitle: const Text('Get help and find answers'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to help page
                },
              ),
              ListTile(
                leading: const Icon(Icons.feedback),
                title: const Text('Send Feedback'),
                subtitle: const Text('Share your thoughts with us'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to feedback page
                },
              ),
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('About'),
                subtitle: const Text('App version and information'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to about page
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        CustomButton(
          text: 'Sign Out',
          type: ButtonType.outline,
          onPressed: () {
            // Handle sign out
            _showSignOutDialog(context);
          },
        ),
      ],
    );
  }

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Handle sign out logic here
              context.go('/login');
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}