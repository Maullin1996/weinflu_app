import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weinflu_app/design/colors.dart';

class DividerWithText extends StatelessWidget {
  final DateTime title;
  const DividerWithText({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final String month = DateFormat('MMMM').format(title);
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Row(
        children: [
          const Expanded(
              child: Divider(
            color: WeinFluColors.brandLightColorBorder,
            thickness: 1.0,
          )),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Text(month),
          ),
          const Expanded(
              child: Divider(
            color: WeinFluColors.brandLightColorBorder,
            thickness: 1.0,
          )),
        ],
      ),
    );
  }
}
