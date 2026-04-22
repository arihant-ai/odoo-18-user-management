import 'package:flutter_test/flutter_test.dart';
import 'package:app/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('Smoke test for DashboardScreen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    // Wait for the navigation/localizations to load
    await tester.pumpAndSettle();

    // Verify that the localized Gujarati title is present
    expect(find.text('સોનું અને ચાંદી લોન મેનેજમેન્ટ'), findsOneWidget);
  });
}
