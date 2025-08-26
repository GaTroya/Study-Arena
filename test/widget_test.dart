import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:study_arena/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Construir la app principal
    await tester.pumpWidget(const StudyArenaApp());

    // En tu app no hay un contador por defecto como en el template de Flutter.
    // Así que mejor verificamos que la HomeScreen se muestre correctamente.
    expect(find.byIcon(Icons.home), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);

    // Simular tap en el ícono de Perfil
    await tester.tap(find.byIcon(Icons.person));
    await tester.pump();

    // Verificar que cambió a la pantalla de perfil
    expect(find.text("Perfil"), findsWidgets);
  });
}
