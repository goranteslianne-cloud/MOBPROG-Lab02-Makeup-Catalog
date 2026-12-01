import 'package:flutter_test/flutter_test.dart';
import 'package:makeup_catalog/main.dart';

void main() {
  testWidgets('Makeup Catalog app loads successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MakeupCatalogApp());

    expect(find.text('Glam Beauty'), findsOneWidget);
    expect(find.text('Matte Lipstick'), findsOneWidget);
  });
}
