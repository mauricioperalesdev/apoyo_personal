import 'package:flutter/material.dart';
import '../data/otras_sustancias_data.dart';
import 'pantallas.dart';

class OtrasSustanciasPantalla extends StatelessWidget {
  const OtrasSustanciasPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Otras sustancias',
      hijos: [
        const Text(
          'Información y prevención',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: verde,
          ),
        ),

        const SizedBox(height: 12),

        const Text(
          'Consulta información educativa sobre los riesgos '
          'para la salud y las señales de emergencia.',
          style: TextStyle(
            fontSize: 15,
            height: 1.5,
          ),
        ),

        const SizedBox(height: 24),

        ...otrasSustanciasData.values.map(
          (info) => InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DetalleSustanciaPantalla(
                    sustancia: info.nombre,
                    icono: Icons.health_and_safety_outlined,
                  ),
                ),
              );
            },
            child: item(
              info.nombre,
              'Información y prevención',
              Icons.health_and_safety_outlined,
            ),
          ),
        ),

        const SizedBox(height: 20),

        const Text(
          'Esta información tiene fines educativos y '
          'no sustituye la atención médica profesional.',
          style: TextStyle(
            fontSize: 12,
            color: Colors.black54,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}