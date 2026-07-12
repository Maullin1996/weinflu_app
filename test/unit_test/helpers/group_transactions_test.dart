import 'package:flutter_test/flutter_test.dart';
import 'package:weinflu_app/entities/transaction_by_day.dart';
import 'package:weinflu_app/pages/helpers/group_transactions.dart';

// Helper para no repetir los 4 parámetros en cada test.
TransactionByDay _makeTransaction({
  required DateTime date,
  String nameTransaction = 'Test transaction',
  bool isIncoming = false,
  double amount = 100.0,
}) {
  return TransactionByDay(
    nameTransaction: nameTransaction,
    isIncoming: isIncoming,
    date: date,
    amount: amount,
  );
}

void main() {
  group('Testing groupByDay', () {
    test('lista vacía retorna lista vacía', () {
      // Arrange
      final List<TransactionByDay> transactions = [];

      // Act
      final result = groupByDay(transactions);

      // Assert
      expect(result, isEmpty);
    });

    test('una sola transacción retorna un grupo con esa transacción', () {
      // Arrange
      final transaction = _makeTransaction(date: DateTime(2026, 7, 8));

      // Act
      final result = groupByDay([transaction]);

      // Assert
      expect(result.length, 1);
      expect(result.first.day, DateTime(2026, 7, 8));
      expect(result.first.transactions.length, 1);
    });

    test('varias transacciones del mismo día se agrupan juntas', () {
      // Arrange
      final transactions = [
        _makeTransaction(
            date: DateTime(2026, 7, 8), nameTransaction: 'Grocery store'),
        _makeTransaction(
            date: DateTime(2026, 7, 8), nameTransaction: 'Client payment'),
        _makeTransaction(
            date: DateTime(2026, 7, 8), nameTransaction: 'Coffee shop'),
      ];

      // Act
      final result = groupByDay(transactions);

      // Assert
      expect(result.length, 1);
      expect(result.first.transactions.length, 3);
    });

    test('transacciones en días distintos crean grupos separados', () {
      // Arrange
      final transactions = [
        _makeTransaction(date: DateTime(2026, 7, 8)),
        _makeTransaction(date: DateTime(2026, 7, 8)),
        _makeTransaction(date: DateTime(2026, 7, 7)),
        _makeTransaction(date: DateTime(2026, 6, 3)),
      ];

      // Act
      final result = groupByDay(transactions);

      // Assert
      expect(result.length, 3);
      expect(result[0].day, DateTime(2026, 7, 8));
      expect(result[0].transactions.length, 2);
      expect(result[1].day, DateTime(2026, 7, 7));
      expect(result[1].transactions.length, 1);
      expect(result[2].day, DateTime(2026, 6, 3));
      expect(result[2].transactions.length, 1);
    });
  });

  group('Testing groupByMonth', () {
    test('lista vacía retorna lista vacía', () {
      // Arrange
      final List<DayGroup> dayGroups = [];

      // Act
      final result = groupByMonth(dayGroups);

      // Assert
      expect(result, isEmpty);
    });

    test('un solo DayGroup retorna un solo TransactionByMonth', () {
      // Arrange
      final dayGroup = DayGroup(day: DateTime(2026, 7, 8), transactions: []);

      // Act
      final result = groupByMonth([dayGroup]);

      // Assert
      expect(result.length, 1);
      expect(result.first.month, DateTime(2026, 7, 8));
      expect(result.first.days.length, 1);
    });

    test('varios DayGroup del mismo mes se agrupan juntos', () {
      // Arrange
      final dayGroups = [
        DayGroup(day: DateTime(2026, 7, 8), transactions: []),
        DayGroup(day: DateTime(2026, 7, 7), transactions: []),
        DayGroup(day: DateTime(2026, 7, 1), transactions: []),
      ];

      // Act
      final result = groupByMonth(dayGroups);

      // Assert
      expect(result.length, 1);
      expect(result.first.days.length, 3);
    });

    test('DayGroups en meses distintos crean TransactionByMonth separados', () {
      // Arrange
      final dayGroups = [
        DayGroup(day: DateTime(2026, 7, 8), transactions: []),
        DayGroup(day: DateTime(2026, 7, 7), transactions: []),
        DayGroup(day: DateTime(2026, 6, 3), transactions: []),
        DayGroup(day: DateTime(2026, 5, 28), transactions: []),
      ];

      // Act
      final result = groupByMonth(dayGroups);

      // Assert
      expect(result.length, 3);
      expect(result[0].month, DateTime(2026, 7, 8));
      expect(result[0].days.length, 2);
      expect(result[1].month, DateTime(2026, 6, 3));
      expect(result[1].days.length, 1);
      expect(result[2].month, DateTime(2026, 5, 28));
      expect(result[2].days.length, 1);
    });
  });
}
