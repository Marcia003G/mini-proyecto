import 'package:flutter_test/flutter_test.dart';
import 'package:mi_portafolio/app.dart';

void main() {
  testWidgets('La aplicación se inicia correctamente',
      (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    expect(find.byType(App), findsOneWidget);
  });
}