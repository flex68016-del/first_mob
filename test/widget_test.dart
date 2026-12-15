import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tp/main.dart';

void main() {
  testWidgets('Catalog shows all products', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ProductCatalogScreen()),
    );

    expect(find.text('Casque Audio Pro'), findsOneWidget);
    expect(find.text('Montre Connectée'), findsOneWidget);
    expect(find.text('Sac à Dos Urbain'), findsOneWidget);
    expect(find.text('Lampe de Bureau LED'), findsOneWidget);
  });

  testWidgets('Changing category filters the catalog', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ProductCatalogScreen()),
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'Mode'));
    await tester.pump();

    expect(find.text('Sac à Dos Urbain'), findsOneWidget);
    expect(find.text('Casque Audio Pro'), findsNothing);
  });

  testWidgets('Favorite button toggles state', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ProductCatalogScreen()),
    );

    final favorite = find.byTooltip('Ajouter aux favoris').first;
    await tester.ensureVisible(favorite);
    await tester.tap(favorite);
    await tester.pump();

    expect(find.byTooltip('Retirer des favoris'), findsOneWidget);
  });

  testWidgets('Catalog adapts to phone and wide layouts', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    await tester.pumpWidget(
      const MaterialApp(home: ProductCatalogScreen()),
    );
    expect(find.text('Catalogue'), findsOneWidget);

    await tester.binding.setSurfaceSize(const Size(700, 900));
    await tester.pump();
    expect(tester.takeException(), isNull);

    await tester.binding.setSurfaceSize(const Size(1200, 900));
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('Catalogue'), findsOneWidget);

    await tester.binding.setSurfaceSize(null);
  });
}
