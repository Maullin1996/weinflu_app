import 'package:flutter/material.dart';
import 'package:weinflu_app/design/colors.dart';
import 'package:weinflu_app/entities/transaction_by_day.dart';
import 'package:weinflu_app/widgets/custom_transaction_info.dart';

class CustomTransactionCard extends StatelessWidget {
  final DayGroup dayGroup;
  const CustomTransactionCard({
    super.key,
    required this.dayGroup,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: WeinFluColors.brandLightColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: List.generate(
              dayGroup.transactions.length,
              (index) {
                final transaction = dayGroup.transactions[index];
                return Column(
                  children: [
                    CustomTransactionInfo(
                      date: dayGroup.day,
                      details: transaction,
                    ),
                    if (dayGroup.transactions.length - 1 > index)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.0),
                        child: Divider(
                          color: WeinFluColors.brandSecondaryColor,
                          thickness: 2.5,
                        ),
                      ),
                  ],
                );
              },
            ),
          )),
    );
  }
}
