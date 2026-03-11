import 'package:flutter/material.dart';

class ResultViewScreen extends StatelessWidget {
  const ResultViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final gender = args['gender'] as String;
    final isPregnant = args['isPregnant'] as bool;
    final weeks = args['weeks'] as int? ?? 0;
    final vals = args['vals'] as Map<String, double>;

    String status = '';
    String recommendation = '';
    Color statusColor = Colors.green;

    if (gender == 'Male' || !isPregnant) {
      if (vals['fasting']! > 1.26 || vals['hba1c']! > 6.5) {
        status = 'Diabetic Range';
        recommendation = 'Major risk detected. See a doctor immediately.';
        statusColor = Colors.red;
      } else if (vals['fasting']! >= 1.00 || vals['hba1c']! >= 5.7) {
        status = 'Pre-diabetic Warning';
        recommendation = 'Monitor diet and consult a doctor.';
        statusColor = Colors.orange;
      } else {
        status = 'Safe';
        recommendation = 'Normal levels maintained.';
        statusColor = Colors.green;
      }
    } else {
      if (weeks < 24) {
        if (vals['fasting']! >= 0.92) {
          status = 'Gestational Diabetes';
          statusColor = Colors.red;
        } else {
          status = 'Safe (Early Phase)';
        }
      } else if (weeks >= 24) {
        if (vals['fasting']! >= 0.92 ||
            vals['oneHour']! >= 1.80 ||
            vals['twoHour']! >= 1.53) {
          status = 'Gestational Diabetes Detected';
          statusColor = Colors.red;
        } else {
          status = 'Safe';
        }
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Screening Result')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.health_and_safety, size: 80, color: statusColor),
              const SizedBox(height: 24),
              Text(
                status,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: statusColor,
                ),
              ),
              const SizedBox(height: 16),
              if (recommendation.isNotEmpty)
                Text(recommendation, textAlign: TextAlign.center),
              const SizedBox(height: 48),
              if (statusColor == Colors.red)
                ElevatedButton(
                  onPressed: () => Navigator.pushReplacementNamed(
                    context,
                    '/diabetic/dashboard',
                  ),
                  child: const Text('Go to Management Dashboard'),
                )
              else
                ElevatedButton(
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/',
                    (route) => false,
                  ),
                  child: const Text('Back to Home'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
