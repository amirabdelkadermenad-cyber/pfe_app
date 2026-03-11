import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/app_settings.dart';
import '../../l10n/app_translations.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<AppSettings>(context);
    final translations = Provider.of<AppTranslations>(context);
    final lang = settings.locale.languageCode;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: _buildSimpleLangSwitcher(context, settings),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.monitor_heart_rounded,
                  size: 80,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                translations.translate('app_title', lang),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                translations.translate('take_control', lang),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 60),
              TextField(
                decoration: InputDecoration(
                  labelText: translations.translate('email', lang),
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: translations.translate('password', lang),
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/status_selection'),
                child: Text(translations.translate('login', lang).toUpperCase()),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    translations.translate('dont_have_account', lang),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(width: 4),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/register'),
                    child: Text(
                      translations.translate('register', lang),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSimpleLangSwitcher(BuildContext context, AppSettings settings) {
    return DropdownButton<String>(
      value: settings.locale.languageCode,
      underline: const SizedBox(),
      icon: Icon(Icons.language_rounded, color: Theme.of(context).colorScheme.primary, size: 20),
      items: const [
        DropdownMenuItem(value: 'en', child: Text('EN', style: TextStyle(fontWeight: FontWeight.bold))),
        DropdownMenuItem(value: 'fr', child: Text('FR', style: TextStyle(fontWeight: FontWeight.bold))),
        DropdownMenuItem(value: 'ar', child: Text('AR', style: TextStyle(fontWeight: FontWeight.bold))),
      ],
      onChanged: (val) {
        if (val != null) settings.setLocale(val);
      },
    );
  }
}
