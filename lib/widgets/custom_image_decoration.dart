import 'package:flutter/material.dart';
import 'package:weinflu_app/design/colors.dart';

class CustomImageDecoration extends StatelessWidget {
  final String img;
  final String name;
  const CustomImageDecoration({
    super.key,
    required this.img,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 69,
      decoration: const BoxDecoration(
          color: WeinFluColors.brandSecondaryColor,
          borderRadius: BorderRadius.all(Radius.circular(12))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(
            image: AssetImage(img),
            width: 30,
          ),
          const SizedBox(width: 12),
          Text(name,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: WeinFluColors.brandLigthDarkColor))
        ],
      ),
    );
  }
}
