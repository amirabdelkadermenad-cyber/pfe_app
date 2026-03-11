import 'package:flutter/material.dart';

class ScreeningRequirementsScreen extends StatelessWidget {
  const ScreeningRequirementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final gender = args['gender'] as String;
    final isPregnant = args['isPregnant'] as bool;
    final weeks = args['weeks'] as int? ?? 0;

    String title = '';
    List<String> tests = [];

    if (gender == 'Male' || !isPregnant) {
      title = 'Standard Screening';
      tests = ['HbA1c', 'Fasting Blood Sugar'];
    } else {
      if (weeks < 24) {
        title = 'Early Pregnancy Screening';
        tests = ['Fasting Blood Sugar'];
      } else if (weeks >= 24 && weeks <= 28) {
        title = 'Gestational Diabetes Screening (OGTT)';
        tests = [
          'Fasting Blood Sugar',
          '1-hour Post-Load (75g)',
          '2-hour Post-Load (75g)',
        ];
      } else {
        title = 'Late Pregnancy Screening';
        tests = ['Consult Specialist Immediately'];
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Tests Required')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF006D77),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'You need to perform the following tests:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 12),
            ...tests.map(
              (t) => ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: Text(t),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(
                  context,
                  '/screening/input',
                  arguments: args,
                ),
                child: const Text('Enter Results'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
