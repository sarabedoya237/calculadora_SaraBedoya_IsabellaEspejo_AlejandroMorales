import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora IMC',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ImcPage(),
    );
  }
}

class ImcPage extends StatefulWidget {
  const ImcPage({super.key});

  @override
  State<ImcPage> createState() => _ImcPageState();
}

class _ImcPageState extends State<ImcPage> {
  final TextEditingController pesoController = TextEditingController();
  final TextEditingController alturaController = TextEditingController();

  double? imc;
  String categoria = "";

  void calcularIMC() {
    final double peso = double.tryParse(pesoController.text) ?? 0;
    final double altura = double.tryParse(alturaController.text) ?? 0;

    if (peso > 0 && altura > 0) {
      setState(() {
        imc = peso / (altura * altura);

        if (imc! < 18.5) {
          categoria = "Bajo peso";
        } else if (imc! < 25) {
          categoria = "Peso normal";
        } else if (imc! < 30) {
          categoria = "Sobrepeso";
        } else {
          categoria = "Obesidad";
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de IMC"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Ingresa tu peso y altura para calcular tu IMC.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              
              // Campo Peso
              TextFormField(
                controller: pesoController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Peso (kg)",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20), // 🔥 Bordes redondeados
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Campo Altura
              TextFormField(
                controller: alturaController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Altura (m)",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20), // 🔥 Bordes redondeados
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Botón Calcular
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20), // 🔥 Botón redondeado
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                onPressed: calcularIMC,
                child: const Text("Calcular IMC"),
              ),
              const SizedBox(height: 20),

              if (imc != null)
                Column(
                  children: [
                    Text(
                      "Tu IMC es: ${imc!.toStringAsFixed(2)}",
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Categoría: $categoria",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                )
            ],
          ),
        ),
      ),
    );
  }
}


