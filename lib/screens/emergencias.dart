
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'pantallas.dart';

class EmergenciasPantalla extends StatelessWidget {
  const EmergenciasPantalla({super.key});

  Future<void> llamarEmergencias(BuildContext context) async {
    final uri = Uri(
      scheme: 'tel',
      path: '911',
    );

    try {
      final abierto = await launchUrl(uri);

      if (!abierto && context.mounted) {
        mostrarAviso(context);
      }
    } catch (_) {
      if (context.mounted) {
        mostrarAviso(context);
      }
    }
  }

  void mostrarAviso(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'No se pudo abrir el marcador. Marca 911 directamente.',
        ),
      ),
    );
  }

  Widget tarjeta(
    String titulo,
    List<String> contenido,
    IconData icono,
    Color color,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icono, color: color),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  titulo,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...contenido.map(
            (texto) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '•',
                    style: TextStyle(color: color),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      texto,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rojo = Colors.red.shade700;

    return Marco(
      titulo: 'Emergencias',
      hijos: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Icon(
                Icons.emergency_outlined,
                size: 65,
                color: rojo,
              ),
              const SizedBox(height: 16),
              Text(
                'Emergencia médica',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: rojo,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Una posible intoxicación requiere atención '
                'inmediata. No esperes a que los síntomas empeoren.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => llamarEmergencias(context),
                  icon: const Icon(Icons.phone),
                  label: const Text(
                    'Llamar al 911',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: rojo,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Número de emergencias en México.',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        tarjeta(
          'Señales de emergencia',
          const [
            'Pérdida de conocimiento o falta de respuesta.',
            'Dificultad para respirar.',
            'Convulsiones.',
            'Dolor intenso en el pecho.',
            'Confusión grave o desorientación repentina.',
            'Coloración azulada o grisácea de los labios.',
          ],
          Icons.warning_amber_rounded,
          rojo,
        ),

        tarjeta(
  '¿Qué hacer?',
  const [
    'Llama inmediatamente al 911 ante una sospecha '
        'de intoxicación grave.',
    'No esperes a que aparezcan o empeoren los síntomas.',
    'Comprueba que el lugar sea seguro antes de acercarte.',
    'Sigue las indicaciones del operador de emergencias.',
    'Permanece cerca de la persona si es seguro hacerlo.',
    'Informa al personal médico sobre lo ocurrido.',
    'Si la persona no responde o no respira normalmente, '
        'comunícalo inmediatamente al operador.',
    'Si eres menor de edad, solicita ayuda a una persona '
        'adulta de confianza sin retrasar la llamada al 911.',
  ],
  Icons.health_and_safety_outlined,
  verde,
),

        tarjeta(
          '¿Qué debes evitar?',
          const [
            'No provoques el vómito.',
            'No administres medicamentos ni remedios caseros.',
            'No des alimentos o bebidas sin indicación médica.',
            'No dejes sola a la persona si es seguro acompañarla.',
            'No retrases la solicitud de atención médica.',
            'No te expongas a sustancias peligrosas.',
          ],
          Icons.block,
          Colors.orange.shade800,
        ),

        const Text(
          'Esta información es educativa y preventiva. '
          'No sustituye la atención médica profesional. '
          'Sigue siempre las instrucciones del personal '
          'de emergencias.',
          style: TextStyle(
            fontSize: 12,
            color: Colors.black54,
            height: 1.5,
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}