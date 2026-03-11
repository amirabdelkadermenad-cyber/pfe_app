import 'package:flutter_test/flutter_test.dart';
import 'package:diabete_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DiabetesApp(isFirstRun: false));

    // Verify that we are on the login screen.
    expect(find.text('Diabetes Assistant'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
