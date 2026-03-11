import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/app_settings.dart';
import '../../l10n/app_translations.dart';

class MedicalHistoryScreen extends StatefulWidget {
  const MedicalHistoryScreen({super.key});

  @override
  State<MedicalHistoryScreen> createState() => _MedicalHistoryScreenState();
}

class _MedicalHistoryScreenState extends State<MedicalHistoryScreen> {
  String gender = 'Male';
  bool parentsDiabetic = false;

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<AppSettings>(context);
    final translations = Provider.of<AppTranslations>(context);
    final lang = settings.locale.languageCode;

    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final isDiabeticArg = args?['isDiabetic'] ?? false;

    return Scaffold(
      appBar: AppBar(title: Text(translations.translate('medical_history', lang))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                translations.translate('health_details', lang),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                translations.translate('medical_history_desc', lang),
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 40),
              if (!isDiabeticArg) ...[
                _buildSectionHeader(context, translations.translate('family_history', lang)),
                Card(
                  child: SwitchListTile(
                    title: Text(translations.translate('parents_diabetic_q', lang)),
                    subtitle: Text(translations.translate('parents_diabetic_sub', lang)),
                    value: parentsDiabetic,
                    onChanged: (val) => setState(() => parentsDiabetic = val),
                    secondary: Icon(Icons.family_restroom_rounded, color: Theme.of(context).colorScheme.primary),
                  ),
                ),
                const SizedBox(height: 24),
              ],
              _buildSectionHeader(context, translations.translate('gender', lang)),
              Card(
                child: RadioGroup<String>(
                  groupValue: gender,
                  onChanged: (val) => setState(() => gender = val!),
                  child: Column(
                    children: [
                      RadioListTile<String>(
                        title: Text(translations.translate('male', lang)),
                        value: 'Male',
                        activeColor: Theme.of(context).colorScheme.primary,
                      ),
                      const Divider(height: 1),
                      RadioListTile<String>(
                        title: Text(translations.translate('female', lang)),
                        value: 'Female',
                        activeColor: Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 60),
              ElevatedButton(
                onPressed: () {
                  if (gender == 'Female') {
                    Navigator.pushNamed(
                      context,
                      '/profile/pregnancy',
                      arguments: isDiabeticArg,
                    );
                  } else {
                    if (isDiabeticArg) {
                      Navigator.pushNamed(context, '/diabetic/dashboard');
                    } else {
                      Navigator.pushNamed(
                        context,
                        '/screening/requirements',
                        arguments: {'gender': 'Male', 'isPregnant': false},
                      );
                    }
                  }
                },
                child: Text(translations.translate('next', lang)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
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
    );
  }
}
