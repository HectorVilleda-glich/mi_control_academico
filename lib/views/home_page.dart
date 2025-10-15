import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/clase.dart';
import 'notas_page.dart';

class HomePage extends StatelessWidget {
  final List<Clase> clases = [
    Clase(nombre: 'Programación Móvil II'),
    Clase(nombre: 'Inglés Intermedio Alto 3'),
    Clase(nombre: 'Programación Web II'),
    Clase(nombre: 'Doctrina Social de la Iglesia'),
  ];

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Mi Control Académico',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('lib/assets/perfil.jpg'),
            ),
            const SizedBox(height: 12),
            Text(
              'Héctor Villeda',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Clases actuales:',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: clases.length,
                itemBuilder: (context, index) {
                  final clase = clases[index];
                  return Card(
                    child: ListTile(
                      title: Text(
                        clase.nombre,
                        style: GoogleFonts.poppins(fontSize: 16),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => NotasPage(clase: clase.nombre),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
