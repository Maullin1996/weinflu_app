import 'package:weinflu_app/entities/transaction_by_day.dart';
import 'package:weinflu_app/entities/transaction_by_month.dart';

List<DayGroup> groupByDay(List<TransactionByDay> transactions) {
  if (transactions.isEmpty) return [];

  bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  List<DayGroup> dayGroup = [];
  List<TransactionByDay> currentDayTransactions = [];
  DateTime currentDay = transactions.first.date;

  for (TransactionByDay t in transactions) {
    if (isSameDay(t.date, currentDay)) {
      currentDayTransactions.add(t);
    } else {
      dayGroup
          .add(DayGroup(day: currentDay, transactions: currentDayTransactions));
      currentDay = t.date;
      currentDayTransactions = [];
      currentDayTransactions.add(t);
    }
  }

  dayGroup.add(DayGroup(day: currentDay, transactions: currentDayTransactions));
  return dayGroup;
}

List<TransactionByMonth> groupByMonth(List<DayGroup> dayGroups) {
  if (dayGroups.isEmpty) return [];

  bool isSameMonth(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month;
  }

  List<TransactionByMonth> monthGroup = [];
  List<DayGroup> currentDayGroup = [];
  DateTime currentDay = dayGroups.first.day;

  for (DayGroup t in dayGroups) {
    if (isSameMonth(t.day, currentDay)) {
      currentDayGroup.add(t);
    } else {
      monthGroup
          .add(TransactionByMonth(month: currentDay, days: currentDayGroup));

      currentDay = t.day;
      currentDayGroup = [];
      currentDayGroup.add(t);
    }
  }
  monthGroup.add(TransactionByMonth(month: currentDay, days: currentDayGroup));
  return monthGroup;
}
