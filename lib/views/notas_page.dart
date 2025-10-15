import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotasPage extends StatefulWidget {
  final String clase;
  const NotasPage({super.key, required this.clase});

  @override
  State<NotasPage> createState() => _NotasPageState();
}

class _NotasPageState extends State<NotasPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController parcial1Controller = TextEditingController();
  final TextEditingController parcial2Controller = TextEditingController();
  final TextEditingController parcial3Controller = TextEditingController();

  double? promedio;

  void calcularPromedio() {
    if (_formKey.currentState!.validate()) {
      final p1 = double.parse(parcial1Controller.text);
      final p2 = double.parse(parcial2Controller.text);
      final p3 = double.parse(parcial3Controller.text);

      setState(() {
        promedio = (p1 + p2 + p3) / 3;
      });
    }
  }

  String? validarNumero(String? value) {
    if (value == null || value.isEmpty) {
      return 'Por favor ingresa un número';
    }
    final num? numero = num.tryParse(value);
    if (numero == null) {
      return 'Solo se permiten números';
    }
    if (numero < 0 || numero > 100) {
      return 'Debe ser un número entre 0 y 100';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notas de ${widget.clase}', style: GoogleFonts.roboto()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: parcial1Controller,
                decoration: const InputDecoration(
                  labelText: 'Parcial 1',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: validarNumero,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: parcial2Controller,
                decoration: const InputDecoration(
                  labelText: 'Parcial 2',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: validarNumero,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: parcial3Controller,
                decoration: const InputDecoration(
                  labelText: 'Parcial 3',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: validarNumero,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: calcularPromedio,
                child: const Text('Calcular Promedio'),
              ),
              const SizedBox(height: 20),
              if (promedio != null)
                Text(
                  'Promedio final: ${promedio!.toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
