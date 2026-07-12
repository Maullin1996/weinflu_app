import 'package:flutter/material.dart';
import 'package:weinflu_app/config/app_routes.dart';
import 'package:weinflu_app/config/providers/user_provider.dart';

import '../design/colors.dart';

class HomeAppBarTitle extends StatelessWidget {
  final String storeName;
  const HomeAppBarTitle({super.key, required this.storeName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          margin: const EdgeInsets.only(right: 12),
          decoration: const BoxDecoration(
              image:
                  DecorationImage(image: AssetImage('assets/images/user.png')),
              borderRadius: BorderRadius.all(Radius.circular(12))),
        ),
        Expanded(
          child: Text(
            storeName,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
        ),
        ContainerHeaderIcon(
            configMargin: const EdgeInsets.only(right: 12),
            iconButton: IconButton(
                onPressed: () => print('presionarion icono notificiaciones'),
                icon: const Icon(
                  Icons.notifications,
                  color: WeinFluColors.brandPrimaryColor,
                ))),
        Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
              border: Border.all(color: WeinFluColors.brandLightColorBorder),
              borderRadius: const BorderRadius.all(Radius.circular(12))),
          child: PopupMenuButton(
            color: WeinFluColors.brandSecondaryColor,
            iconColor: WeinFluColors.brandPrimaryColor,
            onSelected: (value) {
              switch (value) {
                case 'age':
                  print(
                      'su edad es de ${UserProvider.of(context).userData.age}');
                  break;
                case 'logout':
                  Navigator.of(context).pushReplacementNamed(AppRoutes.login);
                  break;
                default:
              }
            },
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(
                    color: WeinFluColors.brandLightColorBorder)),
            itemBuilder: (context) => [
              PopupMenuItem(
                  value: 'age',
                  child: Text(
                    'Edad: ${UserProvider.of(context).userData.age}',
                    style: const TextStyle(fontSize: 16),
                  )),
              const PopupMenuItem(
                  value: 'logout',
                  child: Text(
                    'Cerrar seción',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ))
            ],
          ),
        ),
      ],
    );
  }
}

class ContainerHeaderIcon extends StatelessWidget {
  final IconButton iconButton;
  final EdgeInsets? configMargin;
  const ContainerHeaderIcon(
      {super.key, required this.iconButton, this.configMargin});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      margin: configMargin,
      decoration: BoxDecoration(
          border: Border.all(color: WeinFluColors.brandLightColorBorder),
          borderRadius: const BorderRadius.all(Radius.circular(12))),
      child: iconButton,
    );
  }
}
