import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/proteccion_servicio.dart';

class CompletarRegistroPantalla extends StatefulWidget {
  final VoidCallback onRegistroCompletado;

  const CompletarRegistroPantalla({
    super.key,
    required this.onRegistroCompletado,
  });

  @override
  State<CompletarRegistroPantalla> createState() =>
      _CompletarRegistroPantallaState();
}

class _CompletarRegistroPantallaState
    extends State<CompletarRegistroPantalla> {

  static const verde = Color(0xFF21452C);
  static const lila = Color(0xFFEEEafa);

  final _formKey = GlobalKey<FormState>();
  final _proteccionServicio = ProteccionServicio();

  String? _grupoEdad;
  bool _cargando = false;

  // GUARDAR DECLARACIÓN DE EDAD

  Future<void> _guardarDeclaracion() async {
    if (_cargando ||
        !_formKey.currentState!.validate()) {
      return;
    }

    final grupoEdad = _grupoEdad;

    if (grupoEdad == null) {
      return;
    }

    setState(() {
      _cargando = true;
    });

    try {
      await _proteccionServicio.guardarDeclaracionEdad(
        grupoEdad,
      );

      if (!mounted) return;

      widget.onRegistroCompletado();

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se pudo guardar la declaración. '
            'Comprueba tu conexión e inténtalo nuevamente.',
          ),
        ),
      );

    } finally {
      if (mounted) {
        setState(() {
          _cargando = false;
        });
      }
    }
  }

  // CERRAR SESIÓN

  Future<void> _cerrarSesion() async {
    if (_cargando) return;

    try {
      await FirebaseAuth.instance.signOut();

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se pudo cerrar la sesión.',
          ),
        ),
      );
    }
  }

  // INTERFAZ

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FA),

      appBar: AppBar(
        title: const Text('Completar registro'),
        automaticallyImplyLeading: false,
        backgroundColor: verde,
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),

            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 500,
              ),

              child: Form(
                key: _formKey,

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.stretch,

                  children: [

                    const Icon(
                      Icons.shield_outlined,
                      size: 85,
                      color: verde,
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Completa tu registro',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: verde,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Tu cuenta ya está creada. '
                      'Solo falta completar tu declaración '
                      'de edad.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // SELECTOR DE EDAD

                    DropdownButtonFormField<String>(
                      initialValue: _grupoEdad,

                      decoration: InputDecoration(
                        labelText: 'Grupo de edad',
                        prefixIcon: const Icon(
                          Icons.person_outline,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),

                      items: const [
                        DropdownMenuItem(
                          value: 'menor',
                          child: Text(
                            'Menor de 18 años',
                          ),
                        ),

                        DropdownMenuItem(
                          value: 'adulto',
                          child: Text(
                            '18 años o más',
                          ),
                        ),
                      ],

                      onChanged: _cargando
                          ? null
                          : (valor) {
                              setState(() {
                                _grupoEdad = valor;
                              });
                            },

                      validator: (valor) {
                        if (valor == null) {
                          return 'Selecciona tu grupo de edad.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // AVISO DE PRIVACIDAD

                    Container(
                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: lila,
                        borderRadius:
                            BorderRadius.circular(14),
                      ),

                      child: const Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Icon(
                            Icons.info_outline,
                            color: verde,
                          ),

                          SizedBox(width: 12),

                          Expanded(
                            child: Text(
                              'No solicitamos tu fecha de '
                              'nacimiento ni documentos de '
                              'identidad para esta declaración. '
                              'Selecciona tu grupo de edad '
                              'de manera responsable.',
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // BOTÓN GUARDAR

                    SizedBox(
                      height: 52,

                      child: ElevatedButton(
                        onPressed: _cargando
                            ? null
                            : _guardarDeclaracion,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: verde,
                          foregroundColor: Colors.white,

                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(14),
                          ),
                        ),

                        child: _cargando
                            ? const SizedBox(
                                height: 24,
                                width: 24,

                                child:
                                    CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Guardar y continuar',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // BOTÓN CERRAR SESIÓN

                    TextButton(
                      onPressed: _cargando
                          ? null
                          : _cerrarSesion,

                      child: const Text(
                        'Cerrar sesión',
                        style: TextStyle(
                          color: verde,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Apoyo Personal V2',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}