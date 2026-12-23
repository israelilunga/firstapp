import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:firstapp/main.dart';

void main() {
  testWidgets('Affiche le résultat après une saisie valide', (tester) async {
    await tester.pumpWidget(const ImcApp());

    await tester.enterText(find.byType(TextField).at(0), '70');
    await tester.enterText(find.byType(TextField).at(1), '175');
    await tester.tap(find.text('Voir le résultat'));
    await tester.pumpAndSettle();

    // 70 / (1,75 * 1,75) = 22,9
    expect(find.text('22.9'), findsOneWidget);
    expect(find.text('Corpulence normale'), findsOneWidget);
  });

  testWidgets('Affiche les erreurs si les champs sont vides', (tester) async {
    await tester.pumpWidget(const ImcApp());

    await tester.tap(find.text('Voir le résultat'));
    await tester.pump();

    expect(find.text('Entrez une masse entre 20 et 300 kg'), findsOneWidget);
    expect(find.text('Entrez une taille entre 100 et 250 cm'), findsOneWidget);
    expect(find.text('Votre résultat'), findsNothing);
  });
}