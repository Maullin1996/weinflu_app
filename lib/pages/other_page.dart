import 'package:flutter/material.dart';
import 'package:weinflu_app/config/app_routes.dart';
import 'package:weinflu_app/models/user.dart';
import 'package:weinflu_app/models/weincoder.dart';

class OtherPage extends StatelessWidget {
  final User userData;
  const OtherPage({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Page'),
      ),
      body: Center(
        child: TextButton(
          child: const Text('Hola todo anda bien esto es otra página'),
          onPressed: () {
            //Navigator.of(context).pushNamed(AppRoutes.weincoderPage, arguments: Weincoder(name: 'Mauricio Llanos', movie: 'El señor de los anillos'));
          },
        ),
      ),
    );
  }
}
