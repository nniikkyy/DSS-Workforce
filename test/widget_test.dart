import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dss_nextgen_employee_onboarding_app/app/dss_app.dart';

void main() {
  testWidgets('app shell builds', (WidgetTester tester) async {
    await tester.pumpWidget(const DssApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
