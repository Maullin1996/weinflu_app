import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weinflu_app/design/colors.dart';

class TransactionDayDisplay extends StatelessWidget {
  final DateTime date;
  const TransactionDayDisplay({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    final dayText = DateFormat('EEE').format(date).toUpperCase();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        children: [
          Text(dayText, style: const TextStyle(
            color: WeinFluColors.brandLigthDarkColor,
            fontSize: 16
          ),),
          Text(date.day.toString(), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),),
          if(date.day == DateTime.now().day)
            const Icon(Icons.circle, color: Color.fromARGB(255, 1, 95, 4),size: 14,)
        ],
      ),
    );
  }
}