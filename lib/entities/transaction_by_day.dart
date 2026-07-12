class TransactionByDay {
  final String nameTransaction;
  final bool isIncoming;
  final DateTime date;
  final double amount;

  TransactionByDay(
      {required this.nameTransaction,
      required this.isIncoming,
      required this.date,
      required this.amount});
}

class DayGroup {
  final DateTime day;
  final List<TransactionByDay> transactions;

  DayGroup({required this.day, required this.transactions});
}
