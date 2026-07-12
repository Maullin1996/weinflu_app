class ProductDetail {
  final String pathToProductImage;
  final double amount;
  final String productName;
  final String currentSells;
  final String percentage;
  final DateTime date;
  final TypeProductDetailCard typeProductDetailCard;

  const ProductDetail({
    required this.pathToProductImage,
    required this.amount,
    required this.productName,
    required this.currentSells,
    required this.percentage,
    required this.date,
    required this.typeProductDetailCard,
  });
}

enum TypeProductDetailCard { incomes, outcomes }
