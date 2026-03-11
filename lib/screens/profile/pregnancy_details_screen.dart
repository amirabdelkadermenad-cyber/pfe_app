import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/app_settings.dart';
import '../../l10n/app_translations.dart';

class PregnancyDetailsScreen extends StatefulWidget {
  const PregnancyDetailsScreen({super.key});

  @override
  State<PregnancyDetailsScreen> createState() => _PregnancyDetailsScreenState();
}

class _PregnancyDetailsScreenState extends State<PregnancyDetailsScreen> {
  bool isPregnant = false;
  int weeks = 0;

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<AppSettings>(context);
    final translations = Provider.of<AppTranslations>(context);
    final lang = settings.locale.languageCode;

    final isDiabetic = ModalRoute.of(context)!.settings.arguments as bool? ?? false;

    return Scaffold(
      appBar: AppBar(title: Text(translations.translate('pregnancy_details', lang))),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                translations.translate('almost_there', lang),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                translations.translate('pregnancy_vital_desc', lang),
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 48),
              Card(
                child: SwitchListTile(
                  title: Text(translations.translate('are_you_pregnant', lang)),
                  value: isPregnant,
                  onChanged: (val) => setState(() => isPregnant = val),
                  secondary: Icon(Icons.child_care_rounded, color: Theme.of(context).colorScheme.primary),
                ),
              ),
              if (isPregnant) ...[
                const SizedBox(height: 24),
                TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: translations.translate('how_many_weeks', lang),
                    prefixIcon: const Icon(Icons.calendar_today_rounded),
                  ),
                  onChanged: (val) => weeks = int.tryParse(val) ?? 0,
                ),
              ],
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  if (isDiabetic) {
                    Navigator.pushNamed(context, '/diabetic/dashboard');
                  } else {
                    Navigator.pushNamed(
                      context,
                      '/screening/requirements',
                      arguments: {
                        'gender': 'Female',
                        'isPregnant': isPregnant,
                        'weeks': weeks,
                      },
                    );
                  }
                },
                child: Text(translations.translate('complete_profile', lang)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
