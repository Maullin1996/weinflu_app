import 'package:weinflu_app/entities/card_information.dart';
import 'package:weinflu_app/entities/transaction_records_info.dart';

abstract class Transactions {
  static List<TransactionRecordsInfo> transaction = [
    TransactionRecordsInfo(
      dailyTransaction: DateTime(2026, 7, 8),
      transactionRecords: [
        CardInformation(isIncomming: false, movementName: 'Grocery store', amount: 420.16),
        CardInformation(isIncomming: true, movementName: 'Client payment', amount: 433.45),
      ]),
    TransactionRecordsInfo(
      dailyTransaction: DateTime(2026, 7, 7),
      transactionRecords: [
        CardInformation(isIncomming: true, movementName: 'Salary deposit', amount: 720.92),
        CardInformation(isIncomming: false, movementName: 'Internet bill', amount: 84.45),
        CardInformation(isIncomming: true, movementName: 'Refund', amount: 137.26),
      ]),
    TransactionRecordsInfo(
      dailyTransaction: DateTime(2026, 6, 3),
      transactionRecords: [
        CardInformation(isIncomming: false, movementName: 'Supermarket', amount: 156.80),
        CardInformation(isIncomming: false, movementName: 'Netflix subscription', amount: 15.99),
        CardInformation(isIncomming: true, movementName: 'Refund', amount: 20.00),
        CardInformation(isIncomming: false, movementName: 'Pharmacy', amount: 33.50),
        CardInformation(isIncomming: false, movementName: 'Coffee shop', amount: 5.75),
      ]),
    TransactionRecordsInfo(
      dailyTransaction: DateTime(2026, 5, 28),
      transactionRecords: [
        CardInformation(isIncomming: true, movementName: 'Salary deposit', amount: 1850.00),
        CardInformation(isIncomming: false, movementName: 'Rent payment', amount: 650.00),
        CardInformation(isIncomming: false, movementName: 'Electricity bill', amount: 92.35),
      ]),
    TransactionRecordsInfo(
      dailyTransaction: DateTime(2026, 5, 21),
      transactionRecords: [
        CardInformation(isIncomming: false, movementName: 'Gas station', amount: 45.60),
        CardInformation(isIncomming: true, movementName: 'Freelance payment', amount: 300.00),
      ]),
    TransactionRecordsInfo(
      dailyTransaction: DateTime(2026, 5, 15),
      transactionRecords: [
        CardInformation(isIncomming: false, movementName: 'Restaurant', amount: 68.75),
        CardInformation(isIncomming: false, movementName: 'Online shopping', amount: 210.30),
        CardInformation(isIncomming: true, movementName: 'Refund', amount: 45.00),
        CardInformation(isIncomming: false, movementName: 'Movie tickets', amount: 24.00),
        CardInformation(isIncomming: false, movementName: 'Parking', amount: 8.50),
        CardInformation(isIncomming: true, movementName: 'Cashback reward', amount: 10.20),
      ]),
    TransactionRecordsInfo(
      dailyTransaction: DateTime(2026, 5, 9),
      transactionRecords: [
        CardInformation(isIncomming: true, movementName: 'Bonus payment', amount: 500.00),
        CardInformation(isIncomming: false, movementName: 'Gym membership', amount: 35.00),
      ]),
    TransactionRecordsInfo(
      dailyTransaction: DateTime(2026, 5, 2),
      transactionRecords: [
        CardInformation(isIncomming: false, movementName: 'Phone bill', amount: 28.90),
        CardInformation(isIncomming: false, movementName: 'Coffee shop', amount: 6.50),
        CardInformation(isIncomming: true, movementName: 'Cashback reward', amount: 12.40),
      ]),
  ];
}