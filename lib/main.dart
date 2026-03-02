import 'package:flutter/material.dart';

import 'mispantallas/inicio.dart';
import 'mispantallas/pantalla1.dart';
import 'mispantallas/pantalla2.dart';

void main() {
  runApp(const FinanTrackApp());
}

class FinanTrackApp extends StatelessWidget {
  const FinanTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'FinanTrack Idiomas',

      initialRoute: '/',

      routes: {
        '/': (context) => const Inicio(),

        '/english': (context) => const Pantalla1(),

        '/german': (context) => const Pantalla2(),
      },
    );
  }
}
