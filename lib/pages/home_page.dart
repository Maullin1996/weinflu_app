import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:weinflu_app/config/app_routes.dart';
import 'package:weinflu_app/config/providers/user_provider.dart';
import 'package:weinflu_app/design/colors.dart';
import 'package:weinflu_app/design/radius.dart';
import 'package:weinflu_app/entities/product_detail.dart';
import 'package:weinflu_app/entities/transaction_by_day.dart';
import 'package:weinflu_app/pages/helpers/group_transactions.dart';
import 'package:weinflu_app/mock/transactios.dart';
import 'package:weinflu_app/widgets/custom_money_display.dart';
import 'package:weinflu_app/widgets/custom_transaction_card.dart';
import 'package:weinflu_app/widgets/transaction_day_display.dart';

import '../widgets/home_app_bar_title.dart';
import '../widgets/product_detail.dart';
import '../widgets/summary_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<DayGroup> _groupedData = [];
  var buttonStyleInactive = ElevatedButton.styleFrom(
      elevation: 0,
      backgroundColor: WeinFluColors.brandLightColor,
      shadowColor: WeinFluColors.brandLightColor);
  var buttonStyleActive = ElevatedButton.styleFrom(
      backgroundColor: WeinFluColors.brandSecondaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // <-- Radius
      ));
  Widget currentDetailWidget = const CategoriesWidget();
  late ButtonStyle categorieBtnStyle;
  late ButtonStyle recentTransactionsBtnStyle;

  @override
  void initState() {
    super.initState();
    categorieBtnStyle = buttonStyleActive;
    recentTransactionsBtnStyle = buttonStyleInactive;
    _loadTransactions();
  }

  void _loadTransactions() {
    _groupedData = groupByDay(Transactions.transaction);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 97,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                bottomLeft: WeinFluRadius.small,
                bottomRight: WeinFluRadius.small)),
        title: Padding(
            padding: const EdgeInsets.fromLTRB(16, 45, 16, 12),
            child: HomeAppBarTitle(
              storeName: UserProvider.of(context).userData.name,
            )),
      ),
      body: Column(
        children: [
          const TopHomePageBody(),
          MidHomePageBody(
            categorieBtnStyle: categorieBtnStyle,
            recentTransactionsBtnStyle: recentTransactionsBtnStyle,
            categoriesBtnAction: () {
              setState(() {
                currentDetailWidget = const CategoriesWidget();
                categorieBtnStyle = buttonStyleActive;
                recentTransactionsBtnStyle = buttonStyleInactive;
              });
            },
            recentBtnAction: () {
              setState(() {
                categorieBtnStyle = buttonStyleInactive;
                recentTransactionsBtnStyle = buttonStyleActive;
                currentDetailWidget = RecentTransactions(
                  dayGroups: _groupedData,
                );
              });
            },
          ),
          Expanded(child: currentDetailWidget)
        ],
      ),
    );
  }
}

class TopHomePageBody extends StatelessWidget {
  const TopHomePageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: MediaQuery.of(context).size.width,
      transform: Matrix4.translationValues(0, -12, 0),
      decoration: const BoxDecoration(
          color: WeinFluColors.brandPrimaryColor,
          borderRadius: BorderRadius.only(
              bottomLeft: WeinFluRadius.small,
              bottomRight: WeinFluRadius.small)),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                margin: const EdgeInsets.only(top: 56),
                child: Text(
                  'Your Budget',
                  style: Theme.of(context).textTheme.displaySmall,
                )),
            CustomMoneyDisplay(
              amount: 2868000.12,
              padding: const EdgeInsets.only(top: 8, right: 4),
              amountStyle: Theme.of(context).textTheme.displayLarge!,
              amountStyleSmall: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: WeinFluColors.brandLightColor),
            ),
            SummaryCard(
              typeSummaryCard: TypeSummaryCard.incomes,
              amount: 700000,
              period: 'From January 1 to January 31',
              action: () => print('incomes'),
            ),
            SummaryCard(
              typeSummaryCard: TypeSummaryCard.spending,
              amount: 90000,
              period: 'From January 1 to January 31',
              action: () => print('spending'),
            ),
          ]),
    );
  }
}

class MidHomePageBody extends StatelessWidget {
  final ButtonStyle categorieBtnStyle;
  final ButtonStyle recentTransactionsBtnStyle;
  final void Function()? categoriesBtnAction;
  final void Function()? recentBtnAction;
  const MidHomePageBody(
      {super.key,
      required this.categorieBtnStyle,
      required this.recentTransactionsBtnStyle,
      required this.categoriesBtnAction,
      required this.recentBtnAction});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.only(left: 16, right: 16),
        height: 104,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
            shape: BoxShape.rectangle,
            color: WeinFluColors.brandLightColor,
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ElevatedButton(
                key: const Key('categories-button'),
                style: categorieBtnStyle,
                onPressed: categoriesBtnAction,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 40),
                  child: Text(
                    'Categories',
                    style: TextStyle(
                        color: WeinFluColors.brandDarkColor, fontSize: 14),
                  ),
                )),
            Expanded(
              child: ElevatedButton(
                  key: const Key('recent-transactions-button'),
                  style: recentTransactionsBtnStyle,
                  onPressed: recentBtnAction,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                    child: Text(
                      'Recent transaction',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextStyle(
                          color: WeinFluColors.brandLigthDarkColor,
                          fontSize: 14),
                    ),
                  )),
            ),
          ],
        ));
  }
}

class BottomHomePageBody extends StatelessWidget {
  const BottomHomePageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(height: 88, child: Placeholder());
  }
}

class CategoriesWidget extends StatelessWidget {
  const CategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: true,
      child: ListView(
        children: [
          TextButton(
            style: const ButtonStyle(alignment: Alignment.centerRight),
            child: const Text(
              'View All',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color.fromRGBO(53, 97, 254, 1)),
            ),
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.allCategories);
            },
          ),
          const ProductDetailCard(
            pathToProductImage: 'assets/images/pizza.png',
            amount: 391254.01,
            productName: 'Food & Drink',
            currentSells: '2250',
            percentage: '1.8',
            typeProductDetailCard: TypeProductDetailCard.incomes,
          ),
          const ProductDetailCard(
            typeProductDetailCard: TypeProductDetailCard.incomes,
            pathToProductImage: 'assets/images/tv.png',
            amount: 3176254.01,
            productName: 'Electronics',
            currentSells: '2250',
            percentage: '43.6',
          ),
          const ProductDetailCard(
            typeProductDetailCard: TypeProductDetailCard.outcomes,
            pathToProductImage: 'assets/images/health.png',
            amount: 38.01,
            productName: 'Health',
            currentSells: '110',
            percentage: '25.8',
          ),
          const SizedBox(
            height: 16,
          )
        ],
      ),
    );
  }
}

class RecentTransactions extends StatelessWidget {
  final List<DayGroup> dayGroups;
  const RecentTransactions({super.key, required this.dayGroups});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemBuilder: (context, index) {
          if (index == 0) {
            return Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(AppRoutes.allTransactions);
                },
                style: const ButtonStyle(
                    padding: WidgetStatePropertyAll(EdgeInsetsGeometry.zero)),
                child: const Text(
                  'View All',
                  style: TextStyle(
                      color: WeinFluColors.brandPrimaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold),
                ),
              ),
            );
          }

          final DayGroup dayGroup = dayGroups[index - 1];

          return Padding(
            padding: const EdgeInsets.only(bottom: 24, right: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TransactionDayDisplay(date: dayGroup.day),
                Expanded(
                    child: CustomTransactionCard(
                  dayGroup: dayGroup,
                ))
              ],
            ),
          );
        },
        itemCount: math.min(dayGroups.length, 2) + 1);
  }
}
