import 'package:flutter_test/flutter_test.dart';

import 'package:tiyiselani/main.dart';

void main() {
  testWidgets('Onboarding mostra o nome e o botao Comecar', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Tiyiselani'), findsOneWidget);
    expect(find.text('Começar →'), findsOneWidget);
  });
}
