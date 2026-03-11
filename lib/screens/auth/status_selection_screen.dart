import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/app_settings.dart';
import '../../l10n/app_translations.dart';

class StatusSelectionScreen extends StatelessWidget {
  const StatusSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<AppSettings>(context);
    final translations = Provider.of<AppTranslations>(context);
    final lang = settings.locale.languageCode;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.health_and_safety_rounded,
                    size: 80,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Text(
                translations.translate('welcome', lang),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              Text(
                translations.translate('how_help', lang),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 60),
              _buildModernOption(
                context,
                icon: Icons.monitor_heart_rounded,
                title: translations.translate('have_diabetes', lang),
                subtitle: translations.translate('manage_diabetes_desc', lang),
                onTap: () => Navigator.pushNamed(
                  context,
                  '/profile/physical',
                  arguments: {'isDiabetic': true},
                ),
              ),
              const SizedBox(height: 24),
              _buildModernOption(
                context,
                icon: Icons.query_stats_rounded,
                title: translations.translate('want_check', lang),
                subtitle: translations.translate('screening_desc', lang),
                onTap: () => Navigator.pushNamed(
                  context,
                  '/profile/physical',
                  arguments: {'isDiabetic': false},
                ),
              ),
              const SizedBox(height: 48),
              _buildLanguageSwitcher(context, settings, translations),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: Theme.of(context).colorScheme.primary),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSwitcher(BuildContext context, AppSettings settings, AppTranslations translations) {
    final lang = settings.locale.languageCode;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildLangBtn(context, 'EN', 'en', lang, settings),
          const SizedBox(width: 8),
          _buildLangBtn(context, 'FR', 'fr', lang, settings),
          const SizedBox(width: 8),
          _buildLangBtn(context, 'AR', 'ar', lang, settings),
        ],
      ),
    );
  }

  Widget _buildLangBtn(BuildContext context, String label, String code, String current, AppSettings settings) {
    final isSelected = code == current;
    return TextButton(
      onPressed: () => settings.setLocale(code),
      style: TextButton.styleFrom(
        backgroundColor: isSelected ? Theme.of(context).colorScheme.primary : Colors.transparent,
        foregroundColor: isSelected ? Colors.white : Theme.of(context).colorScheme.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        minimumSize: const Size(48, 36),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
