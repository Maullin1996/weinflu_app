import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weinflu_app/config/providers/user_provider.dart';
import 'package:weinflu_app/models/user.dart';
import 'package:weinflu_app/pages/home_page.dart';
import 'package:weinflu_app/widgets/custom_transaction_card.dart';
import 'package:weinflu_app/widgets/product_detail.dart';

final fakeApp = UserProvider(
  userData: User(name: 'Weincode', age: 18),
  child: const MaterialApp(home: HomePage()),
);

// flutter_test usa por defecto una ventana de 800x600 (tamaño de
// escritorio), mucho más chica y "aplastada" que un celular real.
// Esta función simula un celular normal para que el layout se
// comporte igual que en un dispositivo real.
void _setPhoneSize(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

void main() {
  group('Encontrar los widgets base de HomePage', () {
    testWidgets('muestra el título Your Budget', (widgetTester) async {
      // Arrange
      _setPhoneSize(widgetTester);
      await widgetTester.pumpWidget(fakeApp);

      // Act
      final findedTitle = find.text('Your Budget');

      // Assert
      expect(findedTitle, findsOneWidget);
    });

    testWidgets('muestra las dos SummaryCard (Incomes y Spending)',
        (widgetTester) async {
      // Arrange
      _setPhoneSize(widgetTester);
      await widgetTester.pumpWidget(fakeApp);

      // Act
      final findedIncomes = find.text('Incomes');
      final findedSpending = find.text('Spending');

      // Assert
      expect(findedIncomes, findsOneWidget);
      expect(findedSpending, findsOneWidget);
    });

    testWidgets('por defecto muestra las categorías (ProductDetailCard)',
        (widgetTester) async {
      // Arrange
      _setPhoneSize(widgetTester);
      await widgetTester.pumpWidget(fakeApp);

      // Act
      final findedCards = find.byType(ProductDetailCard);

      // Assert
      expect(findedCards, findsNWidgets(3));
    });
  });

  group('Interacción entre las pestañas Categories y Recent transaction', () {
    testWidgets(
        'al tocar Recent transaction, desaparecen las categorías y '
        'aparecen las transacciones recientes', (widgetTester) async {
      // Arrange
      _setPhoneSize(widgetTester);
      await widgetTester.pumpWidget(fakeApp);
      final recentBtn = find.byKey(const Key('recent-transactions-button'));

      // Act
      await widgetTester.tap(recentBtn);
      await widgetTester.pump();

      // Assert
      expect(find.byType(ProductDetailCard), findsNothing);
      expect(find.byType(CustomTransactionCard), findsWidgets);
    });

    testWidgets(
        'al volver a tocar Categories, reaparecen las ProductDetailCard',
        (widgetTester) async {
      // Arrange
      _setPhoneSize(widgetTester);
      await widgetTester.pumpWidget(fakeApp);
      final recentBtn = find.byKey(const Key('recent-transactions-button'));
      final categoriesBtn = find.byKey(const Key('categories-button'));

      // Act: primero cambiamos a "Recent transaction"...
      await widgetTester.tap(recentBtn);
      await widgetTester.pump();
      // ...y luego regresamos a "Categories"
      await widgetTester.tap(categoriesBtn);
      await widgetTester.pump();

      // Assert
      expect(find.byType(ProductDetailCard), findsNWidgets(3));
      expect(find.byType(CustomTransactionCard), findsNothing);
    });
  });
}
