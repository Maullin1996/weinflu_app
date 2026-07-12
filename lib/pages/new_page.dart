import 'package:flutter/material.dart';
import 'package:weinflu_app/config/app_routes.dart';
import 'package:weinflu_app/models/user.dart';

class NewPage extends StatelessWidget {
  const NewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Page'),),
      body: Center(
        child: TextButton(
          child: const Text('Hola todo anda bien'),
          onPressed: () => Navigator.of(context).pushReplacementNamed(AppRoutes.otherPage, arguments: User(name: 'Mauricio', age: 29)),
          ),
      ),
    );
  }
}