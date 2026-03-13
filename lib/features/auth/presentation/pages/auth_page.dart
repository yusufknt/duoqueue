import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_colors.dart';

/// Auth screen placeholder (Phase 1)
/// doc.md: Google, Discord, Email ile giriş
class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'DuoQueue',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppColors.accentGold,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'League of Legends takım arkadaşı bul',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              const _AuthButton(
                icon: Icons.login_rounded,
                label: 'Google ile Giriş',
              ),
              const SizedBox(height: 12),
              const _AuthButton(
                icon: Icons.chat_rounded,
                label: 'Discord ile Giriş',
              ),
              const SizedBox(height: 12),
              const _AuthButton(
                icon: Icons.email_rounded,
                label: 'Email ile Giriş',
              ),
              const Spacer(),
              TextButton(
                onPressed: () => context.go('/'),
                child: const Text('Geçici: Ana Sayfaya Git'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthButton extends StatelessWidget {
  const _AuthButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {}, // TODO: Auth integration
        icon: Icon(icon, color: AppColors.accentGold),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textPrimary,
          side: const BorderSide(color: AppColors.accentGold),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
