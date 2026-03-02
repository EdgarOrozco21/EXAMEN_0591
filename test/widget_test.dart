import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../lib/main.dart';

void main() {

  testWidgets('Prueba inicial de navegación', (WidgetTester tester) async {

    await tester.pumpWidget(const MyApp());

    expect(find.text('FinanTrack Idiomas'), findsOneWidget);

  });

}