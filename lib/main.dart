import 'package:flutter/material.dart';
import 'views/home_page.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MiControlAcademico());
}

class MiControlAcademico extends StatelessWidget {
  const MiControlAcademico({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Control Académico',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}
