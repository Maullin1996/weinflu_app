import 'package:weinflu_app/entities/transaction_by_day.dart';

class TransactionByMonth {
  final DateTime month;
  final List<DayGroup> days;

  TransactionByMonth({required this.month, required this.days});
}
