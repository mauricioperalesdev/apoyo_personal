import 'package:flutter/material.dart';
import '../models/objetivo.dart';
import '../services/objetivos_servicio.dart';
import 'pantallas.dart';

class InicioPantalla extends StatelessWidget {
  final Function(int) onNavegar;

  const InicioPantalla({
    super.key,
    required this.onNavegar,
  });

  Widget indicador(String valor, String titulo) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            Text(
              valor,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: verde,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final objetivos = objetivosServicio.obtenerObjetivos();

    final objetivosActivos = objetivos
        .where((o) => o.estado == EstadoObjetivo.enCurso)
        .toList();

    final objetivoActual =
        objetivosActivos.isNotEmpty ? objetivosActivos.first : null;

    return Marco(
      titulo: 'Hola, bienvenido',
      nav: true,
      hijos: [
        const Text(
          'Un día a la vez, un gran paso',
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 15),

        if (objetivoActual != null) ...[
          Builder(
            builder: (context) {
              final seguimientos = objetivosServicio
                  .obtenerSeguimientos(objetivoActual.id);

              final diasRegistrados = seguimientos.length;

              final huboConsumo = seguimientos
                  .where(
                    (s) =>
                        s.resultado ==
                        ResultadoSeguimiento.huboConsumo,
                  )
                  .length;

              final avance = objetivosServicio.calcularAvance(
                objetivoActual.id,
                objetivoActual.duracion,
              );

              return tarjeta(
                Column(
                  children: [
                    const Row(
                      children: [
                        CircleAvatar(
                          child: Icon(Icons.track_changes),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Mi objetivo actual',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Text(
                      objetivoActual.sustancia,
                      style: const TextStyle(fontSize: 17),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 16),

                    etiqueta(
                      'En curso · ${objetivoActual.duracion} días',
                    ),

                    const SizedBox(height: 18),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        indicador(
                          '$diasRegistrados',
                          'Días registrados',
                        ),
                        indicador(
                          '$huboConsumo',
                          'Registros de consumo',
                        ),
                        indicador(
                          '${(avance * 100).round()}%',
                          'Avance',
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DetalleObjetivoPantalla(
                              objetivo: objetivoActual,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: verde,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(
                          double.infinity,
                          45,
                        ),
                      ),
                      child: const Text('Ver mi objetivo'),
                    ),
                  ],
                ),
              );
            },
          ),
        ] else
          tarjeta(
            const Column(
              children: [
                Icon(
                  Icons.track_changes,
                  size: 40,
                  color: verde,
                ),
                SizedBox(height: 10),
                Text(
                  'No tienes objetivos en curso.',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Puedes crear uno cuando estés preparado.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

        const SizedBox(height: 20),

        const Text(
          'Resumen de mi actividad',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        tarjeta(
          Column(
            children: [
              Text(
                'Total de objetivos: ${objetivos.length}',
              ),
              const SizedBox(height: 8),
              Text(
                'En curso: ${objetivosActivos.length}',
              ),
              const SizedBox(height: 8),
              Text(
                'Completados: ${objetivos.where((o) => o.estado == EstadoObjetivo.completado).length}',
              ),
              const SizedBox(height: 8),
              Text(
                'Interrumpidos: ${objetivos.where((o) => o.estado == EstadoObjetivo.interrumpido).length}',
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        const Text(
          'Acciones rápidas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        InkWell(
          onTap: () => onNavegar(1),
          child: item(
            'Mis objetivos',
            'Revisar mis metas',
            Icons.track_changes,
          ),
        ),

        InkWell(
          onTap: () => onNavegar(2),
          child: item(
            'Información',
            'Conoce las sustancias',
            Icons.menu_book,
          ),
        ),

        InkWell(
          onTap: () => onNavegar(3),
          child: item(
            'Comunidad',
            'Comparte tu experiencia',
            Icons.people,
          ),
        ),

        tarjeta(
          const Text(
            '“Cada día es una nueva oportunidad '
            'para ser la mejor versión de ti.”',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}