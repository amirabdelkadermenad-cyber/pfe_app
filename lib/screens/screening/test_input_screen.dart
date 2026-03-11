import 'package:flutter/material.dart';

class TestInputScreen extends StatefulWidget {
  const TestInputScreen({super.key});

  @override
  State<TestInputScreen> createState() => _TestInputScreenState();
}

class _TestInputScreenState extends State<TestInputScreen> {
  final _fastingController = TextEditingController();
  final _hba1cController = TextEditingController();
  final _oneHourController = TextEditingController();
  final _twoHourController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final gender = args['gender'] as String;
    final isPregnant = args['isPregnant'] as bool;
    final weeks = args['weeks'] as int? ?? 0;

    bool isStandard = gender == 'Male' || !isPregnant;
    bool isEarlyPreg = isPregnant && weeks < 24;
    bool isOGTT = isPregnant && weeks >= 24 && weeks <= 28;

    return Scaffold(
      appBar: AppBar(title: const Text('Input Results')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            if (isStandard || isEarlyPreg || isOGTT)
              TextField(
                controller: _fastingController,
                decoration: const InputDecoration(
                  labelText: 'Fasting Sugar (g/L)',
                ),
                keyboardType: TextInputType.number,
              ),
            if (isStandard) ...[
              const SizedBox(height: 16),
              TextField(
                controller: _hba1cController,
                decoration: const InputDecoration(labelText: 'HbA1c (%)'),
                keyboardType: TextInputType.number,
              ),
            ],
            if (isOGTT) ...[
              const SizedBox(height: 16),
              TextField(
                controller: _oneHourController,
                decoration: const InputDecoration(
                  labelText: '1-hour Post-Load (g/L)',
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _twoHourController,
                decoration: const InputDecoration(
                  labelText: '2-hour Post-Load (g/L)',
                ),
                keyboardType: TextInputType.number,
              ),
            ],
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/screening/result',
                    arguments: {
                      ...args,
                      'vals': {
                        'fasting':
                            double.tryParse(_fastingController.text) ?? 0,
                        'hba1c': double.tryParse(_hba1cController.text) ?? 0,
                        'oneHour':
                            double.tryParse(_oneHourController.text) ?? 0,
                        'twoHour':
                            double.tryParse(_twoHourController.text) ?? 0,
                      },
                    },
                  );
                },
                child: const Text('View Diagnosis'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
