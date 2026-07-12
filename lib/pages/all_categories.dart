import 'package:flutter/material.dart';
import 'package:weinflu_app/design/colors.dart';
import 'package:weinflu_app/design/copys.dart';
import 'package:weinflu_app/design/radius.dart';
import 'package:weinflu_app/entities/monthly_sales.dart';
import 'package:weinflu_app/mock/categories.dart';
import 'package:weinflu_app/pages/helpers/monthly_sales.dart';
import 'package:weinflu_app/widgets/product_detail.dart';
import 'package:weinflu_app/widgets/sales_statistics_chart.dart';

class AllCategories extends StatefulWidget {
  const AllCategories({super.key});

  @override
  State<AllCategories> createState() => _AllCategoriesState();
}

class _AllCategoriesState extends State<AllCategories> {
  String isSelected = 'All';
  late final List<MonthlySales> _monthlySales;

  @override
  void initState() {
    super.initState();
    _monthlySales = monthlySalesFromCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              WeinfluCopys.recenCtr,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          )),
      body: SafeArea(
        bottom: true,
        child: Column(
          children: [
            Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
                height: 56,
                child: ListView.separated(
                  padding: const EdgeInsets.all(10),
                  scrollDirection: Axis.horizontal,
                  itemCount: Categories.categories.length,
                  itemBuilder: (context, index) {
                    final String categorie = Categories.categories[index];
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
              child: ListView.separated(
                padding: const EdgeInsets.only(left: 12, right: 12, bottom: 20),
                itemCount: Categories.list.length + 1,
                separatorBuilder: (BuildContext context, int index) {
                  return const SizedBox(
                    height: 12,
                  );
                },
                itemBuilder: (BuildContext context, int index) {
                  if (index == 0) {
                    return SalesStatisticsChart(data: _monthlySales);
                  }
                  final categorie = Categories.list[index - 1];
                  return ProductDetailCard(
                      pathToProductImage: categorie.pathToProductImage,
                      amount: categorie.amount,
                      productName: categorie.productName,
                      currentSells: categorie.currentSells,
                      percentage: categorie.currentSells,
                      typeProductDetailCard: categorie.typeProductDetailCard);
                },
              ),
            ))
          ],
        ),
      ),
    );
  }
}
