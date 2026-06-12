import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:catalogo_productos/main.dart';

void main() {
  testWidgets('Smoke test - Verify home screen title', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MiApp());

    // Verify that our app bar contains 'Mi Tienda'.
    expect(find.text('Mi Tienda'), findsOneWidget);
    expect(find.text('Productos Destacados'), findsOneWidget);
  });
}
