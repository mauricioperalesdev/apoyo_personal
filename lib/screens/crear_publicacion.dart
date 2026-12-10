import 'package:flutter/material.dart';
import '../services/comunidad_servicio.dart';
import 'pantallas.dart';

class CrearPublicacionPantalla extends StatefulWidget {
  const CrearPublicacionPantalla({super.key});

  @override
  State<CrearPublicacionPantalla> createState() =>
      _CrearPublicacionPantallaState();
}

class _CrearPublicacionPantallaState
    extends State<CrearPublicacionPantalla> {
  final TextEditingController textoController = TextEditingController();

  String alias = 'Cargando...';
  bool cargando = true;
  bool enviando = false;

  @override
  void initState() {
    super.initState();
    cargarAlias();
  }

  Future<void> cargarAlias() async {
    try {
      final resultado = await comunidadServicio.obtenerAlias();

      if (!mounted) return;

      setState(() {
        alias = resultado ?? 'Usuario anónimo';
        cargando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        alias = 'Usuario anónimo';
        cargando = false;
      });
    }
  }

  Future<void> enviarPublicacion() async {
    final texto = textoController.text.trim();

    if (texto.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe algo antes de publicar.')),
      );
      return;
    }

    setState(() => enviando = true);

    try {
      await comunidadServicio.crearPublicacion(texto);

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => enviando = false);
      }
    }
  }

  @override
  void dispose() {
    textoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Crear publicación',
      hijos: [
        tarjeta(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Comparte tu experiencia',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Este es un espacio para compartir pensamientos, '
                'experiencias y palabras de apoyo.',
              ),
              const SizedBox(height: 20),
              const Text(
                'Publicando como:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Text(alias),
              const SizedBox(height: 18),
              TextField(
                controller: textoController,
                maxLength: 1000,
                maxLines: 7,
                decoration: const InputDecoration(
                  hintText: 'Escribe tu publicación...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: cargando || enviando
                      ? null
                      : enviarPublicacion,
                  child: enviando
                      ? const CircularProgressIndicator()
                      : const Text('Enviar publicación'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Tu publicación será revisada antes de aparecer '
          'en la comunidad. Evita compartir información personal.',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}