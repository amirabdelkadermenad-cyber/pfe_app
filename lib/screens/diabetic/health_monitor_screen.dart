import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../../models/app_settings.dart';
import '../../l10n/app_translations.dart';

class HealthMonitorScreen extends StatelessWidget {
  const HealthMonitorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<AppSettings>(context);
    final translations = Provider.of<AppTranslations>(context);
    final lang = settings.locale.languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Text(translations.translate('day_analysis', lang)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildTrendChart(context, translations, lang),
            const SizedBox(height: 32),
            _buildHistoryList(context, translations, lang),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendChart(BuildContext context, AppTranslations translations, String lang) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              translations.translate('hourly_trends', lang),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF229ED9).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                translations.translate('today_24h', lang),
                style: const TextStyle(fontSize: 12, color: Color(0xFF229ED9), fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        AspectRatio(
          aspectRatio: 1.7,
          child: LineChart(
            LineChartData(
              gridData: const FlGridData(show: false),
              titlesData: const FlTitlesData(show: false),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: [
                    const FlSpot(0, 3),
                    const FlSpot(2.6, 2),
                    const FlSpot(4.9, 5),
                    const FlSpot(6.8, 3.1),
                    const FlSpot(8, 4),
                    const FlSpot(9.5, 3),
                    const FlSpot(11, 4),
                  ],
                  isCurved: true,
                  color: const Color(0xFF229ED9),
                  barWidth: 4,
                  dotData: const FlDotData(show: true),
                  belowBarData: BarAreaData(
                    show: true,
                    color: const Color(0xFF229ED9).withValues(alpha: 0.1),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryList(BuildContext context, AppTranslations translations, String lang) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          translations.translate('hourly_history', lang),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        _buildHistoryItem(context, translations, lang, "14:30", "11,5 mmol/L", true),
        _buildHistoryItem(context, translations, lang, "13:00", "09,2 mmol/L", false),
        _buildHistoryItem(context, translations, lang, "11:30", "08,5 mmol/L", false),
        _buildHistoryItem(context, translations, lang, "09:00", "10,1 mmol/L", true),
      ],
    );
  }

  Widget _buildHistoryItem(
    BuildContext context,
    AppTranslations translations,
    String lang,
    String time,
    String value,
    bool isHigh,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: (isHigh ? Colors.orange : const Color(0xFF229ED9)).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            isHigh ? Icons.warning_amber_rounded : Icons.check_circle_outline_rounded,
            color: isHigh ? Colors.orange : const Color(0xFF229ED9),
          ),
        ),
        title: Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text("${translations.translate('glucose_level', lang)} - $time"),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              isHigh ? translations.translate('elevated', lang) : translations.translate('safe', lang),
              style: TextStyle(
                color: isHigh ? Colors.orange : const Color(0xFF229ED9),
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            const Text("02/03", style: TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
