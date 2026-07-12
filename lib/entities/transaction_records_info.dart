import 'package:weinflu_app/entities/card_information.dart';

class TransactionRecordsInfo {
  final DateTime dailyTransaction;
  final List<CardInformation> transactionRecords;

  TransactionRecordsInfo({required this.dailyTransaction, required this.transactionRecords,});
}