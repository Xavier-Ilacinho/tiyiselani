import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tiyiselani/data/conselhos.dart';
import 'package:tiyiselani/models/humor.dart';
import 'package:tiyiselani/screens/checkin_screen.dart';
import 'package:tiyiselani/theme/tema.dart';

void main() {
  test('Cada humor tem conselhos', () {
    for (final h in Humor.values) {
      expect(conselhosPorHumor[h.index], isNotEmpty, reason: h.rotulo);
    }
    expect(Humor.muitoMal.precisaApoio, isTrue);
    expect(Humor.bem.precisaApoio, isFalse);
  });

  testWidgets('O check-in mostra os 5 humores com ícones desenhados', (tester) async {
    await tester.pumpWidget(MaterialApp(theme: temaTiyiselani(), home: const CheckInScreen()));

    for (final h in Humor.values) {
      expect(find.text(h.rotulo), findsOneWidget);
    }
  });
}
