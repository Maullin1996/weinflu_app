import 'package:flutter/material.dart';
import 'package:weinflu_app/design/colors.dart';
import 'package:weinflu_app/models/weincoder.dart';

class WeincoderPage extends StatelessWidget {
  final Weincoder weincoder;
  const WeincoderPage({super.key, required this.weincoder});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
        radius: 1.3,
              colors: [
                
                Color.fromARGB(255, 210, 210, 253),
                Color(0xFF000080),
              ])
          ),
          child: SafeArea(
            top: true,
            bottom: true,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Center(
                child: Card(
                  shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                color: const Color.fromARGB(255, 239, 241, 243),
                elevation: 0.2,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight:Radius.circular(16) ),
                          color: Color(0xFF000080),
                        ),
                        width: double.infinity,
                        child: Text(
                          weincoder.name, 
                          textAlign: TextAlign.center, 
                          style: const TextStyle(
                            color: WeinFluColors.brandSecondaryColor,
                            fontSize: 24,
                            fontWeight: FontWeight.bold
                            ),)),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'Mi pelicula favorito es "${weincoder.movie}" 💍.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w300
                            )
                        ),
                      ),

                      TextButton(
                        onPressed: () => Navigator.of(context).pop(), 
                        child: const Text(
                          'Regresar al Home',
                          style: TextStyle(
                            fontSize: 20,
                            color: WeinFluColors.brandPrimaryColor,
                            fontWeight: FontWeight.w700
                          ),
                          )
                        )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
  }
}