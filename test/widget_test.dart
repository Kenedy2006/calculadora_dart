// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:evaluacion_02/main.dart';

void main() {
  testWidgets('La calculadora muestra la pantalla inicial', (WidgetTester tester) async {
    // Construye la app y dispara un frame.
    await tester.pumpWidget(CalculatorApp());

    // Verifica que el título y el resultado inicial estén presentes.
    expect(find.text('Calculator'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    // Verifica que los botones principales existan
    expect(find.text('1'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('+'), findsOneWidget);
    expect(find.text('-'), findsOneWidget);
    expect(find.text('x'), findsOneWidget);
    expect(find.text('/'), findsOneWidget);
    expect(find.text('='), findsOneWidget);
    expect(find.text('C'), findsOneWidget);
  });
}
