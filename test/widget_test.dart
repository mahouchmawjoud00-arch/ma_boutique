import 'package:flutter_test/flutter_test.dart';
import 'package:ma_boutique/main.dart';

void main() {
  testWidgets('Ma Boutique application starts', (WidgetTester tester) async {
    await tester.pumpWidget(const MaBoutiqueApp());

    expect(find.text('Ma Boutique'), findsNothing);
    expect(find.byType(MaBoutiqueApp), findsOneWidget);
  });
}
