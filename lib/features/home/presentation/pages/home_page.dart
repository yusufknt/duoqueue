import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';

/// Ana sayfa — doc.md: 3 ana seçenek
/// ⚡ Hızlı Eşleş | 📅 Planlı Eşleşme | 👥 Takım Kur
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              // Profil Özeti (placeholder)
              _ProfileSummaryCard(),
              const SizedBox(height: 24),
              // Hızlı Eşleş
              _ActionCard(
                icon: Icons.flash_on_rounded,
                iconColor: AppColors.accentGold,
                title: 'Hızlı Eşleş',
                subtitle: 'Hemen oyun arkadaşı bul',
                onTap: () {}, // TODO: Quick Match flow
              ),
              const SizedBox(height: 16),
              // Planlı Eşleşme
              _ActionCard(
                icon: Icons.calendar_today_rounded,
                iconColor: Colors.blue,
                title: 'Planlı Eşleşme',
                subtitle: 'İleri tarihli oyun planı oluştur',
                onTap: () {}, // TODO: Scheduled Match flow
              ),
              const SizedBox(height: 16),
              // Takım Kur
              _ActionCard(
                icon: Icons.groups_rounded,
                iconColor: AppColors.success,
                title: 'Takım Kur',
                subtitle: 'Turnuva veya clash için takım oluştur',
                onTap: () {}, // TODO: Team creation flow
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileSummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.backgroundElevated,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.backgroundSecondary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.accentGold.withValues(alpha: 0.2),
                child: Icon(
                  Icons.person_rounded,
                  size: 32,
                  color: AppColors.accentGold,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Profil Özeti',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Giriş yapmadınız',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                    ),
                    Text(
                      'Rank: — | Lane: —',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textMuted,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.backgroundElevated,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.backgroundSecondary),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, size: 32, color: iconColor),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
