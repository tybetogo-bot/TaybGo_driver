import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:teybatdriver/core/l10n/app_localizations.dart';
import 'package:teybatdriver/features/profile/screens/changelog_screen.dart';

void main() {
  testWidgets('ChangelogScreen displays current release 1.0.19+23 and Dec 2 2026 date', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale('en'),
        home: ChangelogScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.textContaining('1.0.19+23'), findsWidgets);
    expect(find.textContaining('2 December 2026'), findsWidgets);
    await tester.scrollUntilVisible(
      find.textContaining('1.0.18+22'),
      300,
      scrollable: find.byType(Scrollable),
    );
    expect(find.textContaining('1.0.18+22'), findsOneWidget);
  });
}
