
import 'package:flutter/material.dart';

import 'ekrani/ekran_popisa.dart';

void main() {
  runApp(const MojPopisApp());
}

class MojPopisApp extends StatelessWidget {
  const MojPopisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Moj popis",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
      ),
      home: const EkranPopisa(),
    );
  }
}
