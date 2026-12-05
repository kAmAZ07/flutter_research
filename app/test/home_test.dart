import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meridian_demo/main.dart';

Future<void> openHome(WidgetTester t, double w, double h) async {
  t.view.devicePixelRatio = 1;
  t.view.physicalSize = Size(w, h);
  addTearDown(t.view.reset);
  await t.pumpWidget(const MeridianApp());
  await t.pumpAndSettle();
}

void main() {
  testWidgets('Each account shows its own details and closes', (t) async {
    await openHome(t, 412, 844);
    expect(find.text('£23,964.52'), findsOneWidget);
    for (final (name, number, kind) in [
      ('Everyday', '4291', 'Current account'),
      ('Reserve Savings', '7732', 'Savings account'),
    ]) {
      await t.tap(find.text(name));
      await t.pumpAndSettle();
      expect(find.text('Account ending'), findsOneWidget);
      expect(find.text(number), findsOneWidget);
      expect(find.text(kind), findsOneWidget);
      await t.tap(find.text('Close'));
      await t.pumpAndSettle();
      expect(find.text('Close'), findsNothing);
    }
  });
  testWidgets('Statements and offer are reachable on a narrow phone', (t) async {
    await openHome(t, 340, 700);
    final statements = find.text('Statements');
    await t.drag(find.byType(ListView), const Offset(0, -310));
    await t.pumpAndSettle();
    await t.tap(statements);
    await t.pumpAndSettle();
    expect(find.text('Recent activity'), findsOneWidget);
    expect(find.text('+£2,850.00'), findsOneWidget);
    await t.tap(find.text('Close'));
    await t.pumpAndSettle();
    await t.scrollUntilVisible(find.text('Check your rate'), 160);
    await t.pumpAndSettle();
    await t.tap(find.text('Check your rate'));
    await t.pumpAndSettle();
    expect(find.text('Close'), findsOneWidget);
    expect(t.takeException(), isNull);
  });
}
