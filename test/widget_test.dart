import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:summit_stories/main.dart';

void main() {
  testWidgets('app opens in local mode', (WidgetTester tester) async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await Hive.initFlutter();
    await Hive.openBox('visits');
    await Hive.openBox('badges');

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(
      find.text(
        'Running in local explorer mode. Cloud login, feed, and sync are temporarily disabled.',
      ),
      findsOneWidget,
    );
  });
}
