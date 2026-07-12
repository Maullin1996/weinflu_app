import 'package:flutter/material.dart';
import 'package:weinflu_app/design/colors.dart';
import 'package:weinflu_app/design/copys.dart';
import 'package:weinflu_app/design/radius.dart';
import 'package:weinflu_app/entities/transaction_by_day.dart';
import 'package:weinflu_app/mock/transactios.dart';
import 'package:weinflu_app/pages/helpers/group_transactions.dart';
import 'package:weinflu_app/widgets/custom_transaction_card.dart';
import 'package:weinflu_app/widgets/divider_with_text.dart';
import 'package:weinflu_app/widgets/transaction_day_display.dart';

class AllTransactions extends StatefulWidget {
  const AllTransactions({super.key});

  @override
  State<AllTransactions> createState() => _AllTransactionsState();
}

class _AllTransactionsState extends State<AllTransactions> {
  DateTime month = DateTime.now();
  late final List<DayGroup> _transactionsByday;
  String isSelected = 'All';

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  void _loadTransactions() {
    _transactionsByday = groupByDay(Transactions.transaction);
    month = DateTime(_transactionsByday.first.day.year,
        _transactionsByday.first.day.month, _transactionsByday.first.day.day);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WeinFluColors.brandLightBackgroundColor,
      appBar: AppBar(
          shadowColor: Colors.transparent,
          centerTitle: false,
          leadingWidth: 56,
          toolbarHeight: 97,
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                  bottomLeft: WeinFluRadius.small,
                  bottomRight: WeinFluRadius.small)),
          backgroundColor: WeinFluColors.brandLightColor,
          leading: Container(
            margin: const EdgeInsets.fromLTRB(16, 45, 0, 12),
            height: 40,
            width: 40,
            decoration: BoxDecoration(
                border: Border.all(color: WeinFluColors.brandLightColorBorder),
                borderRadius: const BorderRadius.all(Radius.circular(12))),
            child: IconButton(
              icon: const Icon(Icons.arrow_back,
                  color: WeinFluColors.brandPrimaryColor),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          title: Padding(
            padding: const EdgeInsets.fromLTRB(0, 45, 16, 12),
            child: Text(
              WeinfluCopys.recenTrx,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          )),
      body: Column(
        children: [
          Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
              height: 56,
              child: ListView.separated(
                padding: const EdgeInsets.all(10),
                scrollDirection: Axis.horizontal,
                itemCount: Transactions.categories.length,
                itemBuilder: (context, index) {
                  final String categorie = Transactions.categories[index];
                  return MaterialButton(
                    onPressed: () => setState(() => isSelected = categorie),
                    height: 35,
                    minWidth: 35,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    color: isSelected == categorie
                        ? WeinFluColors.brandPrimaryColor
                        : WeinFluColors.brandLightColor,
                    child: Text(
                      categorie,
                      style: TextStyle(
                          fontSize: 12,
                          color: isSelected != categorie
                              ? WeinFluColors.brandPrimaryColor
                              : WeinFluColors.brandLightColor),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(
                  width: 16,
                ),
              )),
          Expanded(
            child: SizedBox(
              child: ListView.builder(
                  itemBuilder: (contex, index) {
                    DayGroup dataPerDay = _transactionsByday[index];
                    final bool isLastItem =
                        index == _transactionsByday.length - 1;

                    final bool isLastOfItsMonth = isLastItem ||
                        theMonthChanged(
                            dataPerDay.day, _transactionsByday[index + 1].day);

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 24, right: 8),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TransactionDayDisplay(date: dataPerDay.day),
                              Expanded(
                                  child: CustomTransactionCard(
                                      dayGroup: dataPerDay))
                            ],
                          ),
                          if (isLastOfItsMonth)
                            DividerWithText(
                                title:
                                    dataPerDay.day), // mes que termina, siempre
                        ],
                      ),
                    );
                  },
                  itemCount: _transactionsByday.length),
            ),
          )
        ],
      ),
    );
  }
}

bool theMonthChanged(DateTime a, DateTime b) {
  return a.month != b.month;
}
