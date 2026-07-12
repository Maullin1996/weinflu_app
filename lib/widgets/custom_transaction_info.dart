import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weinflu_app/design/colors.dart';
import 'package:weinflu_app/entities/card_information.dart';
import 'package:weinflu_app/widgets/custom_money_display.dart';

class CustomTransactionInfo extends StatelessWidget {
  final DateTime date;
  final CardInformation details;
  const CustomTransactionInfo({super.key, required this.date, required this.details});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: details.isIncomming ? WeinFluColors.brandSuccessColor : WeinFluColors.brandErrorColor,
            borderRadius: BorderRadius.circular(8)
          ),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Icon(
              details.isIncomming ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
              color:details.isIncomming ? Colors.green : Colors.red,
              size: 28,
            ),
          ),
        ),
        const SizedBox(width: 12,),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                details.movementName, 
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16
                  ),
          
                  ),
              Text(
                formatWithOrdinal(date),
                style: const TextStyle(
                  fontSize: 14,
                  color: WeinFluColors.brandLigthDarkColor
                ),
              )
            ],
          ),
        ),
        CustomMoneyDisplay(
          amount: details.amount,
          isTransaction: true, 
          amountStyle: TextStyle(
            color: details.isIncomming ? Colors.black : Colors.red,
            fontWeight: FontWeight.bold,
            fontSize: 16 
          ), 
          amountStyleSmall: TextStyle(
            color: details.isIncomming ? Colors.black : Colors.red,
            fontWeight: FontWeight.bold,
            fontSize: 12 
          ),
          )
      ],
    );
  }
  String formatWithOrdinal(DateTime date) {
  final day = date.day;
  final weekday = DateFormat('EEEE').format(date); // Tuesday
  final month = DateFormat('MMMM').format(date);   // September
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