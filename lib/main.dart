import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/app_settings.dart';
import 'l10n/app_translations.dart';
import 'theme/app_theme.dart';

import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/auth/status_selection_screen.dart';
import 'screens/profile/physical_data_screen.dart';
import 'screens/profile/medical_history_screen.dart';
import 'screens/profile/pregnancy_details_screen.dart';
import 'screens/screening/requirements_screen.dart';
import 'screens/screening/test_input_screen.dart';
import 'screens/screening/result_view.dart';
import 'screens/diabetic/main_dashboard.dart';
import 'screens/diabetic/health_monitor_screen.dart';
import 'screens/diabetic/ai_assistant_screen.dart';
import 'screens/diabetic/settings_screen.dart';
import 'screens/onboarding/welcome_screen.dart'; // NEW

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final isFirstRun = prefs.getBool('isFirstRun') ?? true;

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppSettings()),
        Provider(create: (_) => AppTranslations()),
      ],
      child: DiabetesApp(isFirstRun: isFirstRun),
    ),
  );
}

class DiabetesApp extends StatelessWidget {
  final bool isFirstRun;
  const DiabetesApp({super.key, required this.isFirstRun});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<AppSettings>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: settings.themeMode,
      locale: settings.locale,
      supportedLocales: const [Locale('en'), Locale('fr'), Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      initialRoute: isFirstRun ? '/welcome' : '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/status_selection': (context) => const StatusSelectionScreen(),
        '/profile/physical': (context) => const PhysicalDataScreen(),
        '/profile/medical': (context) => const MedicalHistoryScreen(),
        '/profile/pregnancy': (context) => const PregnancyDetailsScreen(),
        '/screening/requirements': (context) =>
            const ScreeningRequirementsScreen(),
        '/screening/input': (context) => const TestInputScreen(),
        '/screening/result': (context) => const ResultViewScreen(),
        '/diabetic/dashboard': (context) => const MainDashboard(),
        '/diabetic/logs': (context) => const HealthMonitorScreen(),
        '/diabetic/assistant': (context) => const AiAssistantScreen(),
        '/diabetic/settings': (context) => const SettingsScreen(),
        '/welcome': (context) => const WelcomeScreen(),
      },
    );
  }
}
