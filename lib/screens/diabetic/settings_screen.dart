import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/app_settings.dart';
import '../../l10n/app_translations.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<AppSettings>(context);
    final translations = Provider.of<AppTranslations>(context);
    final lang = settings.locale.languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Text(translations.translate('settings', lang)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildSettingsGroup(
            context,
            title: translations.translate('appearance', lang),
            children: [
              _buildSettingTile(
                context,
                title: translations.translate('dark_mode', lang),
                icon: Icons.dark_mode_outlined,
                trailing: Switch(
                  value: settings.themeMode == ThemeMode.dark,
                  onChanged: (val) => settings.toggleTheme(val),
                ),
              ),
              _buildSettingTile(
                context,
                title: translations.translate('language', lang),
                icon: Icons.language_rounded,
                subtitle: _getLangName(lang),
                onTap: () => _showLanguageDialog(context, settings, translations),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSettingsGroup(
            context,
            title: translations.translate('account', lang),
            children: [
              _buildSettingTile(
                context,
                title: translations.translate('profile_info', lang),
                icon: Icons.person_outline_rounded,
                onTap: () {},
              ),
              _buildSettingTile(
                context,
                title: translations.translate('security', lang),
                icon: Icons.security_rounded,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 48),
          Center(
            child: TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout_rounded, color: Colors.red),
              label: Text(
                translations.translate('logout', lang),
                style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsGroup(BuildContext context, {required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 8),
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Card(
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingTile(
    BuildContext context, {
    required String title,
    required IconData icon,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: trailing ?? (onTap != null ? const Icon(Icons.chevron_right_rounded, size: 20) : null),
    );
  }

  String _getLangName(String code) {
    switch (code) {
      case 'fr': return 'Français';
      case 'ar': return 'العربية';
      default: return 'English';
    }
  }

  void _showLanguageDialog(BuildContext context, AppSettings settings, AppTranslations translations) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(translations.translate('select_language', settings.locale.languageCode)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildDialogOption(context, 'English', () => settings.setLocale('en')),
            _buildDialogOption(context, 'Français', () => settings.setLocale('fr')),
            _buildDialogOption(context, 'العربية', () => settings.setLocale('ar')),
          ],
        ),
      ),
    );
  }

  Widget _buildDialogOption(BuildContext context, String label, VoidCallback onTap) {
    return ListTile(
      title: Text(label),
      onTap: () {
        onTap();
        Navigator.pop(context);
      },
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
