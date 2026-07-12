import 'package:weinflu_app/entities/transaction_by_day.dart';

abstract class Transactions {
  static const List<String> categories = [
    'All',
    'Transportation',
    'Shop',
    'Food and drink',
    'Electronics',
    'Bakey'
  ];
  static List<TransactionByDay> transaction = [
    // 8 de julio 2026
    TransactionByDay(
        nameTransaction: 'Grocery store',
        isIncoming: false,
        date: DateTime(2026, 7, 8),
        amount: 420.16),
    TransactionByDay(
        nameTransaction: 'Client payment',
        isIncoming: true,
        date: DateTime(2026, 7, 8),
        amount: 433.45),

    // 7 de julio 2026
    TransactionByDay(
        nameTransaction: 'Salary deposit',
        isIncoming: true,
        date: DateTime(2026, 7, 7),
        amount: 720.92),
    TransactionByDay(
        nameTransaction: 'Internet bill',
        isIncoming: false,
        date: DateTime(2026, 7, 7),
        amount: 84.45),
    TransactionByDay(
        nameTransaction: 'Refund',
        isIncoming: true,
        date: DateTime(2026, 7, 7),
        amount: 137.26),

    // 3 de junio 2026
    TransactionByDay(
        nameTransaction: 'Supermarket',
        isIncoming: false,
        date: DateTime(2026, 6, 3),
        amount: 156.80),
    TransactionByDay(
        nameTransaction: 'Netflix subscription',
        isIncoming: false,
        date: DateTime(2026, 6, 3),
        amount: 15.99),
    TransactionByDay(
        nameTransaction: 'Refund',
        isIncoming: true,
        date: DateTime(2026, 6, 3),
        amount: 20.00),
    TransactionByDay(
        nameTransaction: 'Pharmacy',
        isIncoming: false,
        date: DateTime(2026, 6, 3),
        amount: 33.50),
    TransactionByDay(
        nameTransaction: 'Coffee shop',
        isIncoming: false,
        date: DateTime(2026, 6, 3),
        amount: 5.75),

    // 28 de mayo 2026
    TransactionByDay(
        nameTransaction: 'Salary deposit',
        isIncoming: true,
        date: DateTime(2026, 5, 28),
        amount: 1850.00),
    TransactionByDay(
        nameTransaction: 'Rent payment',
        isIncoming: false,
        date: DateTime(2026, 5, 28),
        amount: 650.00),
    TransactionByDay(
        nameTransaction: 'Electricity bill',
        isIncoming: false,
        date: DateTime(2026, 5, 28),
        amount: 92.35),

    // 21 de mayo 2026
    TransactionByDay(
        nameTransaction: 'Gas station',
        isIncoming: false,
        date: DateTime(2026, 5, 21),
        amount: 45.60),
    TransactionByDay(
        nameTransaction: 'Freelance payment',
        isIncoming: true,
        date: DateTime(2026, 5, 21),
        amount: 300.00),

    // 15 de mayo 2026
    TransactionByDay(
        nameTransaction: 'Restaurant',
        isIncoming: false,
        date: DateTime(2026, 5, 15),
        amount: 68.75),
    TransactionByDay(
        nameTransaction: 'Online shopping',
        isIncoming: false,
        date: DateTime(2026, 5, 15),
        amount: 210.30),
    TransactionByDay(
        nameTransaction: 'Refund',
        isIncoming: true,
        date: DateTime(2026, 5, 15),
        amount: 45.00),
    TransactionByDay(
        nameTransaction: 'Movie tickets',
        isIncoming: false,
        date: DateTime(2026, 5, 15),
        amount: 24.00),
    TransactionByDay(
        nameTransaction: 'Parking',
        isIncoming: false,
        date: DateTime(2026, 5, 15),
        amount: 8.50),
    TransactionByDay(
        nameTransaction: 'Cashback reward',
        isIncoming: true,
        date: DateTime(2026, 5, 15),
        amount: 10.20),

    // 9 de mayo 2026
    TransactionByDay(
        nameTransaction: 'Bonus payment',
        isIncoming: true,
        date: DateTime(2026, 5, 9),
        amount: 500.00),
    TransactionByDay(
        nameTransaction: 'Gym membership',
        isIncoming: false,
        date: DateTime(2026, 5, 9),
        amount: 35.00),

    // 2 de mayo 2026
    TransactionByDay(
        nameTransaction: 'Phone bill',
        isIncoming: false,
        date: DateTime(2026, 5, 2),
        amount: 28.90),
    TransactionByDay(
        nameTransaction: 'Coffee shop',
        isIncoming: false,
        date: DateTime(2026, 5, 2),
        amount: 6.50),
    TransactionByDay(
        nameTransaction: 'Cashback reward',
        isIncoming: true,
        date: DateTime(2026, 5, 2),
        amount: 12.40),
  ];
}
