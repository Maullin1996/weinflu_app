import 'package:weinflu_app/entities/monthly_sales.dart';
import 'package:weinflu_app/entities/product_detail.dart';
import 'package:weinflu_app/mock/categories.dart';

List<MonthlySales> aggregateMonthlySales({
  required List<ProductDetail> products,
  required DateTime start,
  required DateTime end,
}) {
  bool isSameMonth(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month;

  final List<MonthlySales> result = [];

  DateTime cursor = DateTime(start.year, start.month);
  final DateTime lastMonth = DateTime(end.year, end.month);

  while (!cursor.isAfter(lastMonth)) {
    final productsOfMonth = products.where(
      (p) => isSameMonth(p.date, cursor),
    );

    double income = 0;
    double spending = 0;
    for (final p in productsOfMonth) {
      if (p.typeProductDetailCard == TypeProductDetailCard.incomes) {
        income += p.amount;
      } else {
        spending += p.amount;
      }
    }

    result.add(MonthlySales(
        month: cursor, incomeTotal: income, spendingTotal: spending));

    cursor = DateTime(cursor.year, cursor.month + 1);
  }

  return result;
}

List<MonthlySales> monthlySalesFromCategories() {
  if (Categories.list.isEmpty) return [];

  final dates = Categories.list.map((p) => p.date);
  final DateTime minDate = dates.reduce((a, b) => a.isBefore(b) ? a : b);
  final DateTime maxDate = dates.reduce((a, b) => a.isAfter(b) ? a : b);

  return aggregateMonthlySales(
    products: Categories.list,
    start: minDate,
    end: maxDate,
  );
}
