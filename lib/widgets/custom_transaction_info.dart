import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weinflu_app/design/colors.dart';
import 'package:weinflu_app/entities/transaction_by_day.dart';
import 'package:weinflu_app/widgets/custom_money_display.dart';

class CustomTransactionInfo extends StatelessWidget {
  final DateTime date;
  final TransactionByDay details;
  const CustomTransactionInfo(
      {super.key, required this.date, required this.details});

  static final DateFormat _weekdayFormat = DateFormat('EEEE');
  static final DateFormat _monthFormat = DateFormat('MMMM');

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
              color: details.isIncoming
                  ? WeinFluColors.brandSuccessColor
                  : WeinFluColors.brandErrorColor,
              borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Icon(
              details.isIncoming
                  ? Icons.keyboard_arrow_up_rounded
                  : Icons.keyboard_arrow_down_rounded,
              color: details.isIncoming ? Colors.green : Colors.red,
              size: 28,
            ),
          ),
        ),
        const SizedBox(
          width: 12,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                details.nameTransaction,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                formatWithOrdinal(date),
                style: const TextStyle(
                    fontSize: 14, color: WeinFluColors.brandLigthDarkColor),
              )
            ],
          ),
        ),
        CustomMoneyDisplay(
          amount: details.amount,
          isTransaction: true,
          amountStyle: TextStyle(
              color: details.isIncoming ? Colors.black : Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 16),
          amountStyleSmall: TextStyle(
              color: details.isIncoming ? Colors.black : Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 12),
        )
      ],
    );
  }

  String formatWithOrdinal(DateTime date) {
    final day = date.day;
    final weekday = _weekdayFormat.format(date);
    final month = _monthFormat.format(date);
    final year = date.year;

    return '$weekday ${_ordinal(day)}, $month $year';
  }

  String _ordinal(int day) {
    if (day >= 11 && day <= 13) return '${day}th';
    switch (day % 10) {
      case 1:
        return '${day}st';
      case 2:
        return '${day}nd';
      case 3:
        return '${day}rd';
      default:
        return '${day}th';
    }
  }
}
