import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:academy_app/widgets/custom_text.dart';

void main() {
  testWidgets('custom text renders app widget', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomText(text: 'Learn Student'),
        ),
      ),
    );

    expect(find.text('Learn Student'), findsOneWidget);
  });
}
