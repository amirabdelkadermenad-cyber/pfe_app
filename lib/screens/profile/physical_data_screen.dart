import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/app_settings.dart';
import '../../l10n/app_translations.dart';

class PhysicalDataScreen extends StatelessWidget {
  const PhysicalDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<AppSettings>(context);
    final translations = Provider.of<AppTranslations>(context);
    final lang = settings.locale.languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Text(translations.translate('physical_profile', lang)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                translations.translate('tell_us_more', lang),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                translations.translate('health_risk_desc', lang),
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 48),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: translations.translate('weight', lang),
                  prefixIcon: const Icon(Icons.monitor_weight_outlined),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: translations.translate('height', lang),
                  prefixIcon: const Icon(Icons.height_rounded),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: translations.translate('age', lang),
                  prefixIcon: const Icon(Icons.cake_outlined),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
                  Navigator.pushNamed(
                    context,
                    '/profile/medical',
                    arguments: args,
                  );
                },
                child: Text(translations.translate('continue', lang)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
