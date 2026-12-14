import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/objetivo.dart';
import '../services/objetivos_servicio.dart';
import 'dart:math';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'crear_publicacion.dart';
import '../services/comunidad_servicio.dart';
import '../services/cuenta_servicio.dart';
import '../services/administracion_servicio.dart';
import 'bienvenida.dart' as bienvenida;
import 'privacidad.dart';
import '../data/sustancias_data.dart';
import '../data/otras_sustancias_data.dart';
import 'otras_sustancias.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/fuentes_data.dart';
import 'emergencias.dart';
import '../services/proteccion_servicio.dart';
// COLORES
const verde = Color(0xFF21452C);
const lila = Color(0xFFEEEafa);

// COMPONENTES VISUALES
Widget campo(
  String titulo, {
  String? valor,
  IconData icono = Icons.edit_outlined,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 15,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFE5E6E8)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Icon(icono, size: 16, color: Colors.grey),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  valor ?? titulo,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget boton(String texto, {bool claro = false}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 15),
    decoration: BoxDecoration(
      color: claro ? lila : verde,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      texto,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: claro ? verde : Colors.white,
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
    ),
  );
}

Widget tarjeta(Widget child) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFFE8E8E8)),
    ),
    child: child,
  );
}

Widget item(
  String titulo,
  String subtitulo,
  IconData icono, {
  Color color = verde,
}) {
  return tarjeta(
    Row(
      children: [
        CircleAvatar(
          backgroundColor: lila,
          child: Icon(icono, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitulo,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
        const Icon(
          Icons.chevron_right,
          size: 18,
          color: Colors.grey,
        ),
      ],
    ),
  );
}

Widget etiqueta(String texto) {
  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: 10,
      vertical: 5,
    ),
    decoration: BoxDecoration(
      color: const Color(0xFFE1EFE4),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      texto,
      style: const TextStyle(
        fontSize: 10,
        color: verde,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

Widget progreso(double valor) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: LinearProgressIndicator(
      value: valor,
      minHeight: 7,
      color: const Color(0xFF7262BD),
      backgroundColor: const Color(0xFFE8E4F6),
    ),
  );
}

// ESTRUCTURA GENERAL
class Marco extends StatelessWidget {
  final String titulo;
  final List<Widget> hijos;
  final bool nav;

  const Marco({
    super.key,
    required this.titulo,
    required this.hijos,
    this.nav = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: verde,
        foregroundColor: Colors.white,
        title: Text(
          titulo,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: hijos,
        ),
      ),
      bottomNavigationBar: null,
    );
  }
}

// 1. BIENVENIDA
class BienvenidaPantalla extends StatelessWidget {
  const BienvenidaPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF10291B),
              Color(0xFF47694C),
              Color(0xFFB7A57B),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                const Spacer(),
                const Icon(
                  Icons.spa_outlined,
                  color: Colors.white,
                  size: 75,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Apoyo Personal',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Pequeños pasos, grandes cambios',
                  style: TextStyle(color: Colors.white70),
                ),
                const Spacer(flex: 3),
                boton('Iniciar sesión'),
                const SizedBox(height: 12),
                boton('Crear cuenta', claro: true),
                const SizedBox(height: 15),
                const Text(
                  'Continuar como invitado',
                  style: TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class InicioSesionPantalla extends StatefulWidget {
  final VoidCallback? onInicioExitoso;

  const InicioSesionPantalla({
    super.key,
    this.onInicioExitoso,
  });

  @override
  State<InicioSesionPantalla> createState() =>
      _InicioSesionPantallaState();
}

class _InicioSesionPantallaState extends State<InicioSesionPantalla> {
  final _formKey = GlobalKey<FormState>();

  final _correoController = TextEditingController();
  final _contrasenaController = TextEditingController();

  bool _cargando = false;
  Widget _campoInicioSesion({
  required String titulo,
  required String sugerencia,
  required IconData icono,
  required TextEditingController controller,
  bool ocultar = false,
  TextInputType tipo = TextInputType.text,
  String? Function(String?)? validar,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFE5E6E8)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              Icon(icono, size: 16, color: Colors.grey),
              const SizedBox(width: 10),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  obscureText: ocultar,
                  keyboardType: tipo,
                  validator: validar,
                  style: const TextStyle(fontSize: 13),
                  decoration: InputDecoration(
                    hintText: sugerencia,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 15,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
            ],
          ),
        ),
      ],
    ),
  );
}

  @override
  void dispose() {
    _correoController.dispose();
    _contrasenaController.dispose();
    super.dispose();
  }

  Future<void> _iniciarSesion() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _cargando = true;
    });

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _correoController.text.trim(),
        password: _contrasenaController.text,
      );

      if (!mounted) return;

      widget.onInicioExitoso?.call();
    } on FirebaseAuthException catch (e) {
      String mensaje;

      switch (e.code) {
        case 'user-not-found':
        case 'invalid-credential':
          mensaje = 'Correo o contraseña incorrectos.';
          break;
        case 'wrong-password':
          mensaje = 'La contraseña es incorrecta.';
          break;
        case 'invalid-email':
          mensaje = 'El correo electrónico no es válido.';
          break;
        case 'too-many-requests':
          mensaje = 'Demasiados intentos. Inténtalo más tarde.';
          break;
        default:
          mensaje = 'No se pudo iniciar sesión. Inténtalo nuevamente.';
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensaje)),
      );
    } finally {
      if (mounted) {
        setState(() {
          _cargando = false;
        });
      }
    }
  }
Future<void> _recuperarContrasena() async {
  final correo = _correoController.text.trim();

  if (correo.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Primero ingresa tu correo electrónico.'),
      ),
    );
    return;
  }

  try {
    await FirebaseAuth.instance.sendPasswordResetEmail(
      email: correo,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Si existe una cuenta con ese correo, recibirás instrucciones para recuperar tu contraseña.',
        ),
      ),
    );
  } on FirebaseAuthException catch (e) {
    String mensaje;

    if (e.code == 'invalid-email') {
      mensaje = 'El correo electrónico no es válido.';
    } else {
      mensaje = 'No se pudo enviar el correo. Inténtalo más tarde.';
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }
}
  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Iniciar sesión',
      hijos: [
        const Text(
          'Qué bueno tenerte de vuelta',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 30),

        Form(
          key: _formKey,
          child: Column(
            children: [
              _campoInicioSesion(
                titulo: 'Correo electrónico',
                sugerencia: 'tu@correo.com',
                icono: Icons.email_outlined,
                controller: _correoController,
                tipo: TextInputType.emailAddress,
                validar: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Ingresa tu correo electrónico';
                  }
                  return null;
                },
              ),

              _campoInicioSesion(
                titulo: 'Contraseña',
                sugerencia: 'Tu contraseña',
                icono: Icons.lock_outline,
                controller: _contrasenaController,
                ocultar: true,
                validar: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Ingresa tu contraseña';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        GestureDetector(
          onTap: _cargando ? null : _iniciarSesion,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 15),
            decoration: BoxDecoration(
              color: const Color(0xFF21452C),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: _cargando
                  ? const CircularProgressIndicator(
                      color: Colors.white,
                    )
                  : const Text(
                      'Iniciar sesión',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
            ),
          ),
        ),
        const SizedBox(height: 15),

TextButton(
  onPressed: _recuperarContrasena,
  child: const Text(
    '¿Olvidaste tu contraseña?',
    style: TextStyle(
      color: Color(0xFF21452C),
      fontSize: 13,
    ),
  ),
),
      ],
    );
  }
}
// 2. REGISTRO
class RegistroPantalla extends StatefulWidget {
  final VoidCallback? onRegistroExitoso;

  const RegistroPantalla({
    super.key,
    this.onRegistroExitoso,
  });

  @override
  State<RegistroPantalla> createState() => _RegistroPantallaState();
}

class _RegistroPantallaState extends State<RegistroPantalla> {
  final _formKey = GlobalKey<FormState>();

  final _correoController = TextEditingController();
  final _contrasenaController = TextEditingController();
  final _confirmarController = TextEditingController();

  bool _cargando = false;
  String? _grupoEdad;

  @override
  void dispose() {
    _correoController.dispose();
    _contrasenaController.dispose();
    _confirmarController.dispose();
    super.dispose();
  }

  // REGISTRAR USUARIO
  Future<void> _registrar() async {
    if (_cargando || !_formKey.currentState!.validate()) {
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
      // Crear cuenta en Firebase Authentication.
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _correoController.text.trim(),
        password: _contrasenaController.text,
      );

      // Guardar declaración de edad en Firestore.
      await ProteccionServicio().guardarDeclaracionEdad(
        grupoEdad,
      );

      if (!mounted) return;

      widget.onRegistroExitoso?.call();

    } on FirebaseAuthException catch (e) {
      String mensaje;

      switch (e.code) {
        case 'email-already-in-use':
          mensaje = 'Este correo ya está registrado.';
          break;

        case 'invalid-email':
          mensaje = 'El correo electrónico no es válido.';
          break;

        case 'weak-password':
          mensaje = 'La contraseña es demasiado débil.';
          break;

        case 'network-request-failed':
          mensaje = 'Revisa tu conexión a internet.';
          break;

        default:
          mensaje = 'No se pudo crear la cuenta. Inténtalo nuevamente.';
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(mensaje),
        ),
      );

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se pudo completar el registro. '
            'El acceso a la comunidad permanecerá restringido.',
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

  // CAMPOS DEL FORMULARIO
  Widget _campoRegistro({
    required String titulo,
    required String sugerencia,
    required IconData icono,
    required TextEditingController controller,
    bool ocultar = false,
    TextInputType tipo = TextInputType.text,
    String? Function(String?)? validar,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 6),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: const Color(0xFFE5E6E8),
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const SizedBox(width: 12),

                Icon(
                  icono,
                  size: 16,
                  color: Colors.grey,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: TextFormField(
                    controller: controller,
                    obscureText: ocultar,
                    keyboardType: tipo,
                    validator: validar,
                    enabled: !_cargando,
                    style: const TextStyle(
                      fontSize: 13,
                    ),
                    decoration: InputDecoration(
                      hintText: sugerencia,
                      hintStyle: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 0,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // SELECTOR DE GRUPO DE EDAD
  Widget _selectorEdad() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Grupo de edad',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),

        const SizedBox(height: 8),

        DropdownButtonFormField<String>(
          initialValue: _grupoEdad,
          isExpanded: true,
          decoration: InputDecoration(
            prefixIcon: const Icon(
              Icons.person_outline,
              color: Colors.grey,
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFE5E6E8),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFF21452C),
              ),
            ),
          ),

          hint: const Text(
            'Selecciona tu grupo de edad',
            style: TextStyle(
              fontSize: 13,
            ),
          ),

          items: const [
            DropdownMenuItem(
              value: 'menor',
              child: Text('Menor de 18 años'),
            ),
            DropdownMenuItem(
              value: 'adulto',
              child: Text('18 años o más'),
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
              return 'Selecciona tu grupo de edad';
            }

            return null;
          },
        ),

        const SizedBox(height: 12),

        // AVISO DE PROTECCIÓN
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFEEEafa),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.shield_outlined,
                color: Color(0xFF21452C),
                size: 22,
              ),

              SizedBox(width: 10),

              Expanded(
                child: Text(
                  'La información sobre tu edad se utiliza '
                  'para aplicar medidas de protección y '
                  'seguridad. No solicitamos tu fecha de '
                  'nacimiento ni documentos de identidad.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  // INTERFAZ DE REGISTRO
  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Crear cuenta',
      hijos: [
        const Text(
          'Comienza tu proceso',
          style: TextStyle(
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 30),

        Form(
          key: _formKey,
          child: Column(
            children: [
              // GRUPO DE EDAD
              _selectorEdad(),

              // CORREO ELECTRÓNICO
              _campoRegistro(
                titulo: 'Correo electrónico',
                sugerencia: 'tu@correo.com',
                icono: Icons.email_outlined,
                controller: _correoController,
                tipo: TextInputType.emailAddress,
                validar: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Ingresa tu correo electrónico';
                  }

                  if (!RegExp(
                    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                  ).hasMatch(valor.trim())) {
                    return 'Ingresa un correo válido';
                  }

                  return null;
                },
              ),

              // CONTRASEÑA
              _campoRegistro(
                titulo: 'Contraseña',
                sugerencia: 'Mínimo 6 caracteres',
                icono: Icons.lock_outline,
                controller: _contrasenaController,
                ocultar: true,
                validar: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Ingresa una contraseña';
                  }

                  if (valor.length < 6) {
                    return 'Utiliza al menos 6 caracteres';
                  }

                  return null;
                },
              ),

              // CONFIRMAR CONTRASEÑA
              _campoRegistro(
                titulo: 'Confirmar contraseña',
                sugerencia: 'Repite tu contraseña',
                icono: Icons.lock_outline,
                controller: _confirmarController,
                ocultar: true,
                validar: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Confirma tu contraseña';
                  }

                  if (valor != _contrasenaController.text) {
                    return 'Las contraseñas no coinciden';
                  }

                  return null;
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // BOTÓN DE REGISTRO
        GestureDetector(
          onTap: _cargando ? null : _registrar,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              vertical: 15,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF21452C),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: _cargando
                  ? const CircularProgressIndicator(
                      color: Colors.white,
                    )
                  : const Text(
                      'Registrarse',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
            ),
          ),
        ),

        const SizedBox(height: 22),

        const Center(
          child: Text(
            '¿Ya tienes cuenta? Iniciar sesión',
            style: TextStyle(
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}
// 3. PERFIL ANÓNIMO
class PerfilAnonimoPantalla extends StatefulWidget {
  const PerfilAnonimoPantalla({super.key});

  @override
  State<PerfilAnonimoPantalla> createState() =>
      _PerfilAnonimoPantallaState();
}

class _PerfilAnonimoPantallaState
    extends State<PerfilAnonimoPantalla> {

  final FlutterSecureStorage almacenamiento =
      const FlutterSecureStorage();

  final TextEditingController aliasController =
      TextEditingController();

  bool cargando = true;
  bool guardando = false;

  @override
  void initState() {
    super.initState();
    cargarAlias();
  }

  Future<void> cargarAlias() async {
    String? alias = await almacenamiento.read(
      key: 'alias_comunidad',
    );

    if (alias == null || alias.isEmpty) {
      alias = 'Persona${Random().nextInt(9000) + 1000}';

      await almacenamiento.write(
        key: 'alias_comunidad',
        value: alias,
      );
    }

    if (!mounted) return;

    setState(() {
      aliasController.text = alias!;
      cargando = false;
    });
  }

Future<void> guardarAlias() async {
  final alias = aliasController.text.trim();

  if (alias.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Escribe un nombre anónimo.'),
      ),
    );
    return;
  }

  setState(() {
    guardando = true;
  });

  try {
    // Guardar alias en el dispositivo.
    await almacenamiento.write(
      key: 'alias_comunidad',
      value: alias,
    );

    // Comprobar si existe una cuenta autenticada.
    final usuario = FirebaseAuth.instance.currentUser;

    // Si tiene cuenta, sincronizar el alias con Firestore.
    if (usuario != null) {
      await FirebaseFirestore.instance
          .collection('usuarios')
          .doc(usuario.uid)
          .set({
        'alias': alias,
        'actualizadoEn': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Tu perfil se guardó correctamente.'),
      ),
    );
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('No se pudo guardar el perfil: $e'),
      ),
    );
  } finally {
    if (mounted) {
      setState(() {
        guardando = false;
      });
    }
  }
}
  @override
  void dispose() {
    aliasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Tu perfil anónimo',
      hijos: [
        const Text(
          'Elige un nombre que te represente. '
          'Será visible para la comunidad.',
        ),

        const SizedBox(height: 36),

        const Center(
          child: CircleAvatar(
            radius: 52,
            backgroundColor: lila,
            child: Icon(
              Icons.person,
              color: Color(0xFF7262BD),
              size: 65,
            ),
          ),
        ),

        const SizedBox(height: 30),

        if (cargando)
          const Center(
            child: CircularProgressIndicator(),
          )
        else ...[
          const Text(
            'Nombre anónimo',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 6),

          TextField(
            controller: aliasController,
            maxLength: 20,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.person_outline),
              hintText: 'Escribe tu alias',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          tarjeta(
            const Text(
              'Este nombre no mostrará tu identidad real '
              'y te permitirá participar de forma anónima '
              'en la comunidad.',
              style: TextStyle(fontSize: 12),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: guardando ? null : guardarAlias,
              style: ElevatedButton.styleFrom(
                backgroundColor: verde,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 15,
                ),
              ),
              child: Text(
                guardando ? 'Guardando...' : 'Guardar perfil',
              ),
            ),
          ),
        ],
      ],
    );
  }
}
// 4. INICIO

// 5. MIS OBJETIVOS
class ObjetivosPantalla extends StatefulWidget {
  const ObjetivosPantalla({super.key});

  @override
  State<ObjetivosPantalla> createState() => _ObjetivosPantallaState();
}

class _ObjetivosPantallaState extends State<ObjetivosPantalla> {
  EstadoObjetivo _filtroActual = EstadoObjetivo.enCurso;

  Future<void> abrirNuevoObjetivo() async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NuevoObjetivoPantalla(),
      ),
    );

    if (resultado == true && mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final objetivos = objetivosServicio.obtenerObjetivos();

    final enCurso = objetivos
        .where((o) => o.estado == EstadoObjetivo.enCurso)
        .length;

    final completados = objetivos
        .where((o) => o.estado == EstadoObjetivo.completado)
        .length;

    final interrumpidos = objetivos
        .where((o) => o.estado == EstadoObjetivo.interrumpido)
        .length;

    final filtrados = objetivos
        .where((o) => o.estado == _filtroActual)
        .toList();

    return Marco(
      titulo: 'Mis objetivos',
      nav: true,
      hijos: [
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          children: [
            ChoiceChip(
              label: Text('En curso ($enCurso)'),
              selected: _filtroActual == EstadoObjetivo.enCurso,
              onSelected: (_) {
                setState(() {
                  _filtroActual = EstadoObjetivo.enCurso;
                });
              },
            ),
            ChoiceChip(
              label: Text('Completados ($completados)'),
              selected: _filtroActual == EstadoObjetivo.completado,
              onSelected: (_) {
                setState(() {
                  _filtroActual = EstadoObjetivo.completado;
                });
              },
            ),
            ChoiceChip(
              label: Text('Interrumpidos ($interrumpidos)'),
              selected: _filtroActual == EstadoObjetivo.interrumpido,
              onSelected: (_) {
                setState(() {
                  _filtroActual = EstadoObjetivo.interrumpido;
                });
              },
            ),
          ],
        ),

        const SizedBox(height: 22),

        if (filtrados.isEmpty)
          tarjeta(
            Column(
              children: [
                const Icon(
                  Icons.track_changes,
                  size: 40,
                  color: verde,
                ),
                const SizedBox(height: 10),
                Text(
                  switch (_filtroActual) {
                    EstadoObjetivo.enCurso =>
                      'No tienes objetivos en curso.',
                    EstadoObjetivo.completado =>
                      'Todavía no has completado objetivos.',
                    EstadoObjetivo.interrumpido =>
                      'No tienes objetivos interrumpidos.',
                  },
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Puedes crear uno cuando estés preparado.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

        ...filtrados.map((objetivo) {
          final duracion = objetivo.duracion;

          final diasCompletados =
              objetivosServicio.contarSeguimientos(objetivo.id);

          final avance =
              objetivosServicio.calcularAvance(objetivo.id, duracion);

          final estadoTexto = switch (objetivo.estado) {
            EstadoObjetivo.enCurso => 'En curso',
            EstadoObjetivo.completado => 'Completado',
            EstadoObjetivo.interrumpido => 'Interrumpido',
          };

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetalleObjetivoPantalla(
                        objetivo: objetivo,
                      ),
                    ),
                  );

                  if (mounted) {
                    setState(() {});
                  }
                },
                child: item(
                  'Objetivo: ${objetivo.sustancia}',
                  '$diasCompletados días de $duracion días · $estadoTexto',
                  Icons.track_changes,
                ),
              ),
              progreso(avance),
              const SizedBox(height: 20),
            ],
          );
        }),

        const SizedBox(height: 10),

        ElevatedButton.icon(
          onPressed: abrirNuevoObjetivo,
          icon: const Icon(Icons.add),
          label: const Text('Crear nuevo objetivo'),
          style: ElevatedButton.styleFrom(
            backgroundColor: verde,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
        ),

        const SizedBox(height: 12),

        OutlinedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const HistorialPantalla(),
              ),
            );
          },
          icon: const Icon(Icons.history),
          label: const Text('Consultar historial'),
          style: OutlinedButton.styleFrom(
            foregroundColor: verde,
            minimumSize: const Size(double.infinity, 50),
          ),
        ),
      ],
    );
  }
}

// 6. NUEVO OBJETIVO
class NuevoObjetivoPantalla extends StatefulWidget {
  const NuevoObjetivoPantalla({super.key});

  @override
  State<NuevoObjetivoPantalla> createState() =>
      _NuevoObjetivoPantallaState();
}

class _NuevoObjetivoPantallaState
    extends State<NuevoObjetivoPantalla> {

  String sustancia = 'Alcohol';
  TipoObjetivo tipo = TipoObjetivo.predeterminado;

  final TextEditingController duracionController =
      TextEditingController(text: '7');

  DateTime fechaInicio = DateTime.now();

  @override
  void dispose() {
    duracionController.dispose();
    super.dispose();
  }

  Future<void> seleccionarFecha() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: fechaInicio,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (fecha != null) {
      setState(() {
        fechaInicio = fecha;
      });
    }
  }

Future<void> guardarObjetivo() async {
    final dias = int.tryParse(duracionController.text);

    if (dias == null || dias < 1 || dias > 365) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingresa una duración entre 1 y 365 días.'),
        ),
      );
      return;
    }

    final objetivo = Objetivo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      sustancia: sustancia,
      tipo: tipo,
      fechaInicio: fechaInicio,
      fechaFin: fechaInicio.add(Duration(days: dias)),
    );

    await objetivosServicio.crearObjetivo(objetivo);

if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Objetivo creado correctamente.'),
      ),
    );

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Nuevo objetivo',
      hijos: [
        const Text(
          'Sustancia',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 8),

        DropdownButtonFormField<String>(
          initialValue: sustancia,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
          items: [
            'Alcohol',
            'Tabaco',
            'Cannabis',
            'Otra',
          ].map((nombre) {
            return DropdownMenuItem(
              value: nombre,
              child: Text(nombre),
            );
          }).toList(),
          onChanged: (valor) {
            if (valor != null) {
              setState(() {
                sustancia = valor;
              });
            }
          },
        ),

        const SizedBox(height: 20),

        const Text(
          'Tipo de objetivo',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        RadioGroup<TipoObjetivo>(
          groupValue: tipo,
          onChanged: (valor) {
            if (valor != null) {
              setState(() {
                tipo = valor;
              });
            }
          },
          child: Column(
            children: const [
              RadioListTile(
                title: Text('Predeterminado'),
                value: TipoObjetivo.predeterminado,
              ),
              RadioListTile(
                title: Text('Personalizado'),
                value: TipoObjetivo.personalizado,
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        const Text(
          'Fecha de inicio',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        ListTile(
          leading: const Icon(Icons.calendar_month),
          title: Text(
            '${fechaInicio.day.toString().padLeft(2, '0')}/'
            '${fechaInicio.month.toString().padLeft(2, '0')}/'
            '${fechaInicio.year}',
          ),
          trailing: const Icon(Icons.edit_calendar),
          onTap: seleccionarFecha,
        ),

        const SizedBox(height: 12),

        const Text(
          'Duración en días',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: duracionController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Ejemplo: 7',
          ),
        ),

        const SizedBox(height: 25),

        ElevatedButton(
          onPressed: guardarObjetivo,
          style: ElevatedButton.styleFrom(
            backgroundColor: verde,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          child: const Text('Guardar objetivo'),
        ),
      ],
    );
  }
}

// 7. DETALLE DEL OBJETIVO
// 7. DETALLE DEL OBJETIVO
class DetalleObjetivoPantalla extends StatefulWidget {
  final Objetivo objetivo;

  const DetalleObjetivoPantalla({
    super.key,
    required this.objetivo,
  });

  @override
  State<DetalleObjetivoPantalla> createState() =>
      _DetalleObjetivoPantallaState();
}

class _DetalleObjetivoPantallaState
    extends State<DetalleObjetivoPantalla> {

  String formatearFecha(DateTime fecha) {
    return '${fecha.day.toString().padLeft(2, '0')}/'
        '${fecha.month.toString().padLeft(2, '0')}/'
        '${fecha.year}';
  }
  Future<void> cambiarEstado(EstadoObjetivo nuevoEstado) async {
  final confirmar = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Confirmar acción'),
      content: Text(
        nuevoEstado == EstadoObjetivo.completado
            ? '¿Deseas marcar este objetivo como completado?'
            : '¿Deseas interrumpir este objetivo?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Confirmar'),
        ),
      ],
    ),
  );

  if (confirmar != true || !mounted) return;

  await objetivosServicio.cambiarEstado(
    widget.objetivo.id,
    nuevoEstado,
  );

  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Estado del objetivo actualizado.'),
    ),
  );

  Navigator.pop(context, true);
}

  @override
  Widget build(BuildContext context) {
    final objetivo = widget.objetivo;

    final duracion = objetivo.duracion;

    final diasCompletados =
        objetivosServicio.contarSeguimientos(objetivo.id);

    final avance =
        objetivosServicio.calcularAvance(objetivo.id, duracion);

    final tipo = objetivo.tipo == TipoObjetivo.predeterminado
        ? 'Predeterminado'
        : 'Personalizado';

    final estado = switch (objetivo.estado) {
      EstadoObjetivo.enCurso => 'En curso',
      EstadoObjetivo.completado => 'Completado',
      EstadoObjetivo.interrumpido => 'Interrumpido',
    };

    return Marco(
      titulo: 'Detalle del objetivo',
      hijos: [
        item(
          'Objetivo: ${objetivo.sustancia}',
          estado,
          Icons.track_changes,
        ),

        const SizedBox(height: 12),

        Text(
          '${formatearFecha(objetivo.fechaInicio)} - '
          '${formatearFecha(objetivo.fechaFin)}',
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 20),

        progreso(avance),

        const SizedBox(height: 12),

        Text(
          '$diasCompletados días registrados de $duracion días',
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 20),

        campo(
          'Sustancia',
          valor: objetivo.sustancia,
        ),

        campo(
          'Tipo de objetivo',
          valor: tipo,
        ),

        campo(
          'Estado',
          valor: estado,
        ),

        campo(
          'Duración',
          valor: '$duracion días',
        ),

        campo(
          'Fecha de inicio',
          valor: formatearFecha(objetivo.fechaInicio),
          icono: Icons.calendar_month,
        ),

        campo(
          'Fecha de finalización',
          valor: formatearFecha(objetivo.fechaFin),
          icono: Icons.calendar_month,
        ),

        const SizedBox(height: 20),

        ElevatedButton(
          onPressed: () async {
            final resultado = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    RegistrarSeguimientoPantalla(
                  objetivo: objetivo,
                ),
              ),
            );

            if (resultado == true && mounted) {
              setState(() {});
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: verde,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          child: const Text('Registrar seguimiento'),
        ),
        if (objetivo.estado == EstadoObjetivo.enCurso) ...[
  const SizedBox(height: 12),

  OutlinedButton.icon(
    onPressed: () {
      cambiarEstado(EstadoObjetivo.completado);
    },
    icon: const Icon(Icons.check_circle_outline),
    label: const Text('Completar objetivo'),
    style: OutlinedButton.styleFrom(
      foregroundColor: verde,
      minimumSize: const Size(double.infinity, 50),
    ),
  ),

  const SizedBox(height: 10),

  OutlinedButton.icon(
    onPressed: () {
      cambiarEstado(EstadoObjetivo.interrumpido);
    },
    icon: const Icon(Icons.pause_circle_outline),
    label: const Text('Interrumpir objetivo'),
    style: OutlinedButton.styleFrom(
      foregroundColor: Colors.red,
      minimumSize: const Size(double.infinity, 50),
    ),
  ),
],
      ],
    );
  }
}
// 8. REGISTRAR SEGUIMIENTO
class RegistrarSeguimientoPantalla extends StatefulWidget {
  final Objetivo objetivo;

  const RegistrarSeguimientoPantalla({
    super.key,
    required this.objetivo,
  });

  @override
  State<RegistrarSeguimientoPantalla> createState() =>
      _RegistrarSeguimientoPantallaState();
}

class _RegistrarSeguimientoPantallaState
    extends State<RegistrarSeguimientoPantalla> {

  ResultadoSeguimiento? resultado;

  DateTime fecha = DateTime.now();

  Future<void> seleccionarFecha() async {
    final seleccion = await showDatePicker(
      context: context,
      initialDate: fecha,
      firstDate: widget.objetivo.fechaInicio,
      lastDate: DateTime.now(),
    );

    if (seleccion != null) {
      setState(() {
        fecha = seleccion;
      });
    }
  }

Future<void> guardar() async {
  if (resultado == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Selecciona un resultado para continuar.'),
      ),
    );
    return;
  }

  final guardado = await objetivosServicio.registrarSeguimiento(
    Seguimiento(
      objetivoId: widget.objetivo.id,
      fecha: fecha,
      resultado: resultado!,
    ),
  );

  if (!mounted) return;

  if (!guardado) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ya existe un registro para esta fecha.'),
      ),
    );
    return;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Seguimiento registrado correctamente.'),
    ),
  );

  Navigator.pop(context, true);
}

  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Registrar seguimiento',
      hijos: [
        const Text(
          'Objetivo seleccionado',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 8),

        item(
          widget.objetivo.sustancia,
          'Registro personal',
          Icons.track_changes,
        ),

        const SizedBox(height: 15),

        const Text(
          'Fecha del registro',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        ListTile(
          leading: const Icon(Icons.calendar_month),
          title: Text(
            '${fecha.day.toString().padLeft(2, '0')}/'
            '${fecha.month.toString().padLeft(2, '0')}/'
            '${fecha.year}',
          ),
          trailing: const Icon(Icons.edit_calendar),
          onTap: seleccionarFecha,
        ),

        const SizedBox(height: 20),

        const Text(
          '¿Cómo fue tu día?',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        RadioGroup<ResultadoSeguimiento>(
          groupValue: resultado,
          onChanged: (valor) {
            setState(() {
              resultado = valor;
            });
          },
          child: Column(
            children: const [
              RadioListTile(
                value: ResultadoSeguimiento.sinConsumo,
                title: Text('Sin consumo'),
                subtitle: Text('Hoy no consumí.'),
              ),
              RadioListTile(
                value: ResultadoSeguimiento.huboConsumo,
                title: Text('Hubo consumo'),
                subtitle: Text('Hoy hubo consumo.'),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        ElevatedButton(
          onPressed: guardar,
          style: ElevatedButton.styleFrom(
            backgroundColor: verde,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          child: const Text('Guardar seguimiento'),
        ),
      ],
    );
  }
}
// 9. HISTORIAL
class HistorialPantalla extends StatelessWidget {
  const HistorialPantalla({super.key});

  String formatearFecha(DateTime fecha) {
    return '${fecha.day.toString().padLeft(2, '0')}/'
        '${fecha.month.toString().padLeft(2, '0')}/'
        '${fecha.year}';
  }

  @override
  Widget build(BuildContext context) {
    final registros = <Seguimiento>[];

    // Obtener todos los seguimientos guardados
    for (final objetivo in objetivosServicio.obtenerObjetivos()) {
      registros.addAll(
        objetivosServicio.obtenerSeguimientos(objetivo.id),
      );
    }

    // Ordenar del más reciente al más antiguo
    registros.sort((a, b) => b.fecha.compareTo(a.fecha));

    return Marco(
      titulo: 'Historial',
      hijos: [
        const Text(
          'Mis registros de seguimiento',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        if (registros.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(25),
              child: Text(
                'Todavía no tienes registros de seguimiento.',
                textAlign: TextAlign.center,
              ),
            ),
          ),

        ...registros.map((registro) {
          final objetivo =
              objetivosServicio.obtenerPorId(registro.objetivoId);

          final sinConsumo =
              registro.resultado == ResultadoSeguimiento.sinConsumo;

          final resultado = sinConsumo
              ? 'Sin consumo'
              : 'Hubo consumo';

          return item(
            formatearFecha(registro.fecha),
            '${objetivo?.sustancia ?? 'Objetivo'} · $resultado',
            sinConsumo ? Icons.check_circle : Icons.cancel,
            color: sinConsumo ? Colors.green : Colors.red,
          );
        }),
      ],
    );
  }
}

// 10. SUSTANCIAS
class SustanciasPantalla extends StatelessWidget {
  const SustanciasPantalla({super.key});

  Widget categoria(
    BuildContext context,
    String nombre,
    String descripcion,
    IconData icono,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              if (nombre == 'Otras sustancias') {
                return const OtrasSustanciasPantalla();
              }

              return DetalleSustanciaPantalla(
                sustancia: nombre,
                icono: icono,
              );
            },
          ),
        );
      },
      child: item(nombre, descripcion, icono),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Sustancias',
      nav: true,
      hijos: [
        const Text(
          'Conoce los efectos y riesgos para tu salud.',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 18),

        categoria(
          context,
          'Alcohol',
          'Efectos y riesgos para la salud',
          Icons.local_bar,
        ),

        categoria(
          context,
          'Tabaco',
          'Consecuencias del consumo',
          Icons.smoking_rooms,
        ),

        categoria(
          context,
          'Marihuana',
          'Información y prevención',
          Icons.eco,
        ),

        categoria(
          context,
          'Cocaína',
          'Riesgos físicos y psicológicos',
          Icons.science,
        ),

        categoria(
          context,
          'Metanfetaminas',
          'Consecuencias y riesgos',
          Icons.warning_amber,
        ),

        categoria(
          context,
          'Otras sustancias',
          'Información y prevención',
          Icons.medication,
        ),
      ],
    );
  }
}
// 11. DETALLE DE SUSTANCIA
class DetalleSustanciaPantalla extends StatelessWidget {
  final String sustancia;
  final IconData icono;

  const DetalleSustanciaPantalla({
    super.key,
    this.sustancia = 'Alcohol',
    this.icono = Icons.local_bar,
  });

  Widget seccion(
    String titulo,
    List<String> contenido,
    IconData iconoSeccion, {
    Color color = verde,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(iconoSeccion, color: color),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  titulo,
                  style: TextStyle(
                    fontSize: 17,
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
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '•',
                    style: TextStyle(
                      color: color,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      texto,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.4,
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

  // Abrir una fuente oficial.
  Future<void> abrirFuente(
    BuildContext context,
    String fuente,
  ) async {
    final enlace = obtenerEnlaceFuente(fuente);

    if (enlace == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enlace no disponible.'),
        ),
      );
      return;
    }

    try {
      final abierto = await launchUrl(
        Uri.parse(enlace),
        mode: LaunchMode.externalApplication,
      );

      if (!abierto && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo abrir el enlace.'),
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo abrir el navegador.'),
          ),
        );
      }
    }
  }

  // Sección de fuentes oficiales.
  Widget seccionFuentes(
    BuildContext context,
    List<String> fuentes,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: verde.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.menu_book_outlined,
                color: verde,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Fuentes de información',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: verde,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Text(
            'Consulta información en sitios oficiales.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 12),

          ...fuentes.map(
            (fuente) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Material(
                color: lila,
                borderRadius: BorderRadius.circular(12),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  leading: const Icon(
                    Icons.language,
                    color: verde,
                  ),
                  title: Text(
                    fuente,
                    style: const TextStyle(
                      fontSize: 14,
                      color: verde,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.open_in_new,
                    color: verde,
                    size: 18,
                  ),
                  onTap: obtenerEnlaceFuente(fuente) != null
                      ? () => abrirFuente(context, fuente)
                      : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Icono alternativo cuando no existe una imagen.
  Widget iconoAlternativo() {
    return Center(
      child: Icon(
        icono,
        color: verde,
        size: 80,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final info = sustanciasData[sustancia] ??
        otrasSustanciasData[sustancia];

    if (info == null) {
      return Marco(
        titulo: sustancia,
        hijos: [
          const Text(
            'Información no disponible.',
          ),
        ],
      );
    }

    return Marco(
      titulo: info.nombre,
      hijos: [
        // Ilustración educativa.
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: lila,
            borderRadius: BorderRadius.circular(20),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: info.imagen != null
                ? Image.asset(
                    info.imagen!,
                    fit: BoxFit.cover,
                    semanticLabel:
                        'Ilustración educativa de ${info.nombre}',
                    errorBuilder: (context, error, stackTrace) {
                      return iconoAlternativo();
                    },
                  )
                : iconoAlternativo(),
          ),
        ),

        const SizedBox(height: 24),

        // Nombre de la sustancia.
        Text(
          info.nombre,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: verde,
          ),
        ),

        const SizedBox(height: 12),

        // Descripción general.
        Text(
          info.descripcion,
          style: const TextStyle(
            fontSize: 16,
            height: 1.5,
          ),
        ),

        const SizedBox(height: 24),

        // Aviso preventivo general.
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: lila,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.info_outline,
                color: verde,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Los efectos y riesgos pueden variar según '
                  'la sustancia y las condiciones de salud de '
                  'cada persona. Esta información no permite '
                  'realizar un diagnóstico médico.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: verde,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Efectos a corto plazo.
        seccion(
          'Efectos a corto plazo',
          info.efectosCortoPlazo,
          Icons.access_time,
        ),

        // Efectos a largo plazo.
        seccion(
          'Efectos a largo plazo',
          info.efectosLargoPlazo,
          Icons.calendar_month_outlined,
        ),

        // Riesgos para la salud.
        seccion(
          'Riesgos para la salud',
          info.riesgos,
          Icons.warning_amber_rounded,
          color: Colors.orange.shade800,
        ),

        // Señales de dependencia.
        seccion(
          'Señales de dependencia',
          info.senalesDependencia,
          Icons.psychology_outlined,
        ),

        // Señales de emergencia.
        seccion(
          'Señales de emergencia',
          info.senalesEmergencia,
          Icons.emergency_outlined,
          color: Colors.red.shade700,
        ),

        // Acceso a la pantalla de emergencias.
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const EmergenciasPantalla(),
                ),
              );
            },
            icon: const Icon(
              Icons.emergency_outlined,
            ),
            label: const Text(
              '¿Qué hacer ante una emergencia?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Recomendaciones preventivas.
        seccion(
          'Recomendaciones',
          info.recomendaciones,
          Icons.health_and_safety_outlined,
        ),

        // Fuentes oficiales.
        seccionFuentes(
          context,
          info.fuentes,
        ),

        // Aviso médico.
        const Text(
          'Esta información tiene fines educativos y '
          'preventivos. No sustituye la atención médica '
          'ni el diagnóstico de un profesional de salud.',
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
}// 12. COMUNIDAD
class ComunidadPantalla extends StatefulWidget {
  const ComunidadPantalla({super.key});

  @override
  State<ComunidadPantalla> createState() => _ComunidadPantallaState();
}

class _ComunidadPantallaState extends State<ComunidadPantalla> {
  int pestanaSeleccionada = 0;

Future<bool> comprobarAccesoComunidad() async {
  return ProteccionServicio().puedeAccederComunidad();
}

Widget _accesoRestringido() {
  return Marco(
    titulo: 'Comunidad',
    nav: true,
    hijos: [
      const SizedBox(height: 30),

      const Icon(
        Icons.shield_outlined,
        size: 85,
        color: verde,
      ),

      const SizedBox(height: 20),

      const Text(
        'Comunidad temporalmente restringida',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.bold,
          color: verde,
        ),
      ),

      const SizedBox(height: 16),

      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: lila,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Column(
          children: [
            Text(
              'Tu seguridad es importante',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 12),

            Text(
              'Estamos implementando medidas de protección '
              'para garantizar un espacio seguro y responsable.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
              ),
            ),

            SizedBox(height: 16),

            Text(
              'Puedes continuar utilizando tus objetivos '
              'personales, el seguimiento diario y toda '
              'la información educativa.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

@override
Widget build(BuildContext context) {
  return FutureBuilder<bool>(
    future: comprobarAccesoComunidad(),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      if (snapshot.data != true) {
        return _accesoRestringido();
      }

      return _contenidoComunidad(context);
    },
  );
}

Widget _contenidoComunidad(BuildContext context) {
  final usuario = FirebaseAuth.instance.currentUser;

    return Marco(
      titulo: 'Comunidad',
      nav: true,
      hijos: [
        // PESTAÑAS
        Row(
          children: [
            TextButton(
              onPressed: () {
                setState(() {
                  pestanaSeleccionada = 0;
                });
              },
              child: Text(
                'Publicaciones',
                style: TextStyle(
                  fontWeight: pestanaSeleccionada == 0
                      ? FontWeight.bold
                      : FontWeight.normal,
                  color: pestanaSeleccionada == 0
                      ? verde
                      : Colors.grey,
                ),
              ),
            ),
            const SizedBox(width: 10),
            TextButton(
              onPressed: () {
                setState(() {
                  pestanaSeleccionada = 1;
                });
              },
              child: Text(
                'Mis publicaciones',
                style: TextStyle(
                  fontWeight: pestanaSeleccionada == 1
                      ? FontWeight.bold
                      : FontWeight.normal,
                  color: pestanaSeleccionada == 1
                      ? verde
                      : Colors.grey,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        // BOTÓN CREAR PUBLICACIÓN
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.add),
            label: const Text('Crear publicación'),
            onPressed: () async {
              final resultado = await Navigator.push<bool>(
                context,
                MaterialPageRoute(
                  builder: (_) => const CrearPublicacionPantalla(),
                ),
              );

              if (resultado == true && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Tu publicación está pendiente de revisión.',
                    ),
                  ),
                );
              }
            },
          ),
        ),

        const SizedBox(height: 18),

        // PESTAÑA: PUBLICACIONES
        if (pestanaSeleccionada == 0)
          StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: FirebaseFirestore.instance
                .collection('publicaciones')
                .where(
                  'estadoModeracion',
                  isEqualTo: 'aprobada',
                )
                .orderBy('fecha', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState ==
                  ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (snapshot.hasError) {
                return Text(
                  'Error de Firebase:\n${snapshot.error}',
                  style: const TextStyle(color: Colors.red),
                );
              }

              final publicaciones = snapshot.data?.docs ?? [];

              if (publicaciones.isEmpty) {
                return tarjeta(
                  const Text(
                    'Todavía no hay publicaciones aprobadas.',
                  ),
                );
              }

              return Column(
                children: publicaciones.map((documento) {
                  final datos = documento.data();

                  final alias =
                      datos['alias'] as String? ?? 'Usuario anónimo';

                  final texto =
                      datos['texto'] as String? ?? '';

                  return tarjeta(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🟣 $alias',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(texto),

const SizedBox(height: 14),

Row(
  mainAxisAlignment: MainAxisAlignment.end,
  children: [
    TextButton.icon(
      onPressed: FirebaseAuth.instance.currentUser == null
          ? null
          : () async {
              final resultado = await Navigator.push<bool>(
                context,
                MaterialPageRoute(
                  builder: (_) => ReportarPublicacionPantalla(
                    publicacionId: documento.id,
                  ),
                ),
              );

              if (resultado == true && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Gracias. Tu reporte fue enviado.',
                    ),
                  ),
                );
              }
            },
      icon: const Icon(Icons.flag_outlined),
      label: const Text('Reportar'),
    ),
  ],
),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          )

        // PESTAÑA: MIS PUBLICACIONES
        else if (usuario == null)
          tarjeta(
            const Text(
              'Inicia sesión para consultar tus publicaciones.',
            ),
          )

        else
          StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: FirebaseFirestore.instance
                .collection('publicaciones_privadas')
                .where(
                  'autorUid',
                  isEqualTo: usuario.uid,
                )
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (snapshot.hasError) {
                return Text(
                  'Error de Firebase:\\n${snapshot.error}',
                  style: const TextStyle(color: Colors.red),
                );
              }

              final publicacionesPrivadas = snapshot.data?.docs ?? [];

              if (publicacionesPrivadas.isEmpty) {
                return tarjeta(
                  const Text(
                    'Todavía no has creado publicaciones.',
                  ),
                );
              }

              return Column(
                children: publicacionesPrivadas.map((documentoPrivado) {
                  return StreamBuilder<
                      DocumentSnapshot<Map<String, dynamic>>>(
                    stream: FirebaseFirestore.instance
                        .collection('publicaciones')
                        .doc(documentoPrivado.id)
                        .snapshots(),
                    builder: (context, publicacionSnapshot) {
                      if (publicacionSnapshot.connectionState ==
                          ConnectionState.waiting) {
                        return tarjeta(
                          const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }

                      if (publicacionSnapshot.hasError) {
                        return tarjeta(
                          const Text(
                            'No se pudo cargar esta publicación.',
                          ),
                        );
                      }

                      if (!publicacionSnapshot.hasData ||
                          !publicacionSnapshot.data!.exists) {
                        return const SizedBox.shrink();
                      }

                      final datos = publicacionSnapshot.data!.data()!;

                      final texto = datos['texto'] as String? ?? '';
                      final estado =
                          datos['estadoModeracion'] as String? ??
                              'pendiente';

                      Color colorEstado = Colors.orange;

                      if (estado == 'aprobada') {
                        colorEstado = Colors.green;
                      } else if (estado == 'rechazada') {
                        colorEstado = Colors.red;
                      } else if (estado == 'retirada') {
                        colorEstado = Colors.grey;
                      }

                      return tarjeta(
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(texto),
                            const SizedBox(height: 14),
                            Row(
                              children: [
                                const Text(
                                  'Estado: ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  estado.toUpperCase(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: colorEstado,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }).toList(),
              );
            },
          ),
      ],
    );
  }
}

// 13. PUBLICACIÓN
class PublicacionPantalla extends StatelessWidget {
  const PublicacionPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Publicación',
      hijos: [
        tarjeta(
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '🟣 NombreAnónimo',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6),
              Text(
                'hace 2 horas',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 11,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Hoy completé una semana sin consumo. '
                'Me siento mucho mejor 💪',
              ),
              SizedBox(height: 15),
              Text('❤️ 12       ♡ 3'),
            ],
          ),
        ),
        const Text(
          'Comentarios',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 14),
        item(
          'CaminoLibre',
          '¡Felicidades! Sigue así 🙌',
          Icons.account_circle,
        ),
        item(
          'VidaNueva',
          'Es un gran logro, cada día cuenta.',
          Icons.account_circle,
        ),
        const SizedBox(height: 25),
        campo(
          'Escribe un comentario...',
          valor: 'Escribe un comentario...',
        ),
      ],
    );
  }
}

// 14. CONFIGURACIÓN
// 14. CONFIGURACIÓN
class ConfiguracionPantalla extends StatelessWidget {
  const ConfiguracionPantalla({super.key});

  Future<void> _cerrarSesion(BuildContext context) async {
    try {
      final usuario = FirebaseAuth.instance.currentUser;

      if (usuario != null) {
        await FirebaseAuth.instance.signOut();
      } else {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (context) =>
                const bienvenida.BienvenidaPantalla(),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo cerrar la sesión.'),
        ),
      );
    }
  }

  Future<void> _eliminarCuenta(BuildContext context) async {
    final contrasena = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return const _DialogoEliminarCuenta();
      },
    );

    if (contrasena == null || contrasena.isEmpty) return;

    try {
      await cuentaServicio.eliminarCuenta(contrasena);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tu cuenta fue eliminada correctamente.'),
        ),
      );

      Navigator.of(context).popUntil((route) => route.isFirst);
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst('Exception: ', ''),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Más',
      nav: true,
      hijos: [

        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    const PerfilAnonimoPantalla(),
              ),
            );
          },
          child: item(
            'Mi perfil anónimo',
            'Administra tu identidad en la comunidad',
            Icons.account_circle_outlined,
          ),
        ),

        // PRIVACIDAD Y DATOS PERSONALES
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    const PrivacidadPantalla(),
              ),
            );
          },
          child: item(
            'Privacidad y datos personales',
            'Consulta cómo protegemos tu información',
            Icons.privacy_tip_outlined,
          ),
        ),

        

        

        

        FutureBuilder<bool>(
          future: esCuentaAdministradora(),
          builder: (context, snapshot) {
            if (snapshot.connectionState ==
                ConnectionState.waiting) {
              return item(
                'Verificando permisos...',
                'Consultando cuenta de administrador',
                Icons.hourglass_empty,
              );
            }

            if (snapshot.hasError || snapshot.data != true) {
              return item(
                'Sin permisos de administrador',
                'Acceso restringido',
                Icons.lock_outline,
              );
            }

            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const AdministracionPantalla(),
                  ),
                );
              },
              child: item(
                'Administración',
                'Revisar reportes de la comunidad',
                Icons.admin_panel_settings_outlined,
              ),
            );
          },
        ),

        if (FirebaseAuth.instance.currentUser != null)
          InkWell(
            onTap: () => _eliminarCuenta(context),
            child: item(
              'Eliminar mi cuenta',
              'Eliminar cuenta y publicaciones',
              Icons.delete_outline,
              color: Colors.red,
            ),
          ),

        InkWell(
          onTap: () => _cerrarSesion(context),
          child: item(
            'Cerrar sesión',
            '',
            Icons.logout,
            color: Colors.red,
          ),
        ),
      ],
    );
  }
}
class ReportarPublicacionPantalla extends StatefulWidget {
  final String publicacionId;

  const ReportarPublicacionPantalla({
    super.key,
    required this.publicacionId,
  });

  @override
  State<ReportarPublicacionPantalla> createState() =>
      _ReportarPublicacionPantallaState();
}

class _ReportarPublicacionPantallaState
    extends State<ReportarPublicacionPantalla> {
  String? motivoSeleccionado;
  bool enviando = false;

  final List<String> motivos = [
    'Acoso o insultos',
    'Promoción del consumo',
    'Información personal',
    'Contenido inapropiado',
    'Otro motivo',
  ];

  Future<void> enviarReporte() async {
    if (motivoSeleccionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecciona un motivo para reportar.'),
        ),
      );
      return;
    }

    setState(() => enviando = true);

    try {
      await comunidadServicio.reportarPublicacion(
        widget.publicacionId,
        motivoSeleccionado!,
      );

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
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Reportar publicación',
      hijos: [
        tarjeta(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '¿Por qué deseas reportar esta publicación?',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Selecciona el motivo que mejor describa '
                'el problema.',
              ),
              const SizedBox(height: 18),
              ...motivos.map(
  (motivo) {
    final seleccionado = motivoSeleccionado == motivo;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(motivo),
      leading: Icon(
        seleccionado
            ? Icons.radio_button_checked
            : Icons.radio_button_off,
        color: seleccionado ? verde : Colors.grey,
      ),
      onTap: () {
        setState(() {
          motivoSeleccionado = motivo;
        });
      },
    );
  },
),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: enviando ? null : enviarReporte,
                  child: enviando
                      ? const CircularProgressIndicator()
                      : const Text('Enviar reporte'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Los reportes son privados y serán revisados '
          'para mantener segura la comunidad.',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
class AdministracionPantalla extends StatelessWidget {
  const AdministracionPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Panel de administración',
      hijos: [
        // ENCABEZADO: PUBLICACIONES PENDIENTES
        tarjeta(
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Publicaciones pendientes',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Revisa y modera las publicaciones de la comunidad.',
              ),
            ],
          ),
        ),

        // LISTA DE PUBLICACIONES PENDIENTES
        StreamBuilder(
          stream: administracionServicio.obtenerPublicacionesPendientes(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {
              return const Text(
                'No se pudieron cargar las publicaciones.',
              );
            }

            final publicaciones = snapshot.data?.docs ?? [];

            if (publicaciones.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Text('No hay publicaciones pendientes.'),
              );
            }

            return Column(
              children: publicaciones.map((documento) {
                final datos = documento.data();

                return tarjeta(
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        datos['alias'] ?? 'Usuario anónimo',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(datos['texto'] ?? ''),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  RevisionPublicacionPantalla(
                                publicacionId: documento.id,
                              ),
                            ),
                          );
                        },
                        child: const Text('Moderar publicación'),
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
          },
        ),

        // ENCABEZADO: REPORTES RECIBIDOS
        tarjeta(
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Reportes recibidos',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Revisa los reportes enviados por la comunidad.',
              ),
            ],
          ),
        ),

        // LISTA DE REPORTES
        StreamBuilder(
          stream: administracionServicio.obtenerReportes(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {
              return const Text(
                'No se pudieron cargar los reportes.',
              );
            }

            final reportes = snapshot.data?.docs ?? [];

            if (reportes.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'No hay reportes pendientes de revisión.',
                  ),
                ),
              );
            }

            return Column(
              children: reportes.map((documento) {
                final datos = documento.data();
                final revisado =
                    datos['estadoRevision'] == 'revisado';

                return tarjeta(
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Reporte recibido',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        revisado
                            ? 'Estado: Revisado'
                            : 'Estado: Pendiente',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: revisado
                              ? Colors.green
                              : Colors.orange,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Motivo: ${datos['motivo'] ?? 'Sin motivo'}',
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Publicación: ${datos['publicacionId'] ?? 'No disponible'}',
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  RevisionPublicacionPantalla(
                                publicacionId:
                                    datos['publicacionId'],
                              ),
                            ),
                          );
                        },
                        child: const Text('Revisar publicación'),
                      ),
                      if (!revisado) ...[
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () async {
                            try {
                              await administracionServicio
                                  .marcarReporteRevisado(
                                documento.id,
                              );

                              if (!context.mounted) return;

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Reporte marcado como revisado.',
                                  ),
                                ),
                              );
                            } catch (e) {
                              if (!context.mounted) return;

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'No se pudo actualizar el reporte: $e',
                                  ),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            'Marcar como revisado',
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}class RevisionPublicacionPantalla extends StatelessWidget {
  final String publicacionId;

  const RevisionPublicacionPantalla({
    super.key,
    required this.publicacionId,
  });

  @override
  Widget build(BuildContext context) {
    return Marco(
      titulo: 'Revisar publicación',
      hijos: [
        FutureBuilder(
          future: administracionServicio.obtenerPublicacion(publicacionId),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError || !snapshot.hasData) {
              return const Text(
                'No se pudo cargar la publicación.',
              );
            }

            final documento = snapshot.data!;

            if (!documento.exists) {
              return const Text(
                'La publicación ya no existe.',
              );
            }

            final datos = documento.data()!;
            final estado = datos['estadoModeracion'] ?? 'pendiente';

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                tarjeta(
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        datos['alias'] ?? 'Usuario anónimo',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(datos['texto'] ?? ''),
                      const SizedBox(height: 12),
                      Text('Estado actual: $estado'),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                ElevatedButton(
                  onPressed: estado == 'aprobada'
                      ? null
                      : () => cambiarEstado(context, 'aprobada'),
                  child: const Text('Aprobar publicación'),
                ),

                ElevatedButton(
                  onPressed: estado == 'rechazada'
                      ? null
                      : () => cambiarEstado(context, 'rechazada'),
                  child: const Text('Rechazar publicación'),
                ),

                ElevatedButton(
                  onPressed: estado == 'retirada'
                      ? null
                      : () => cambiarEstado(context, 'retirada'),
                  child: const Text('Retirar publicación'),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Future<void> cambiarEstado(
    BuildContext context,
    String estado,
  ) async {
    try {
      await administracionServicio.cambiarEstado(
        publicacionId,
        estado,
      );

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Estado de publicación actualizado.'),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No se pudo actualizar: $e'),
        ),
      );
    }
  }
}
Future<bool> esCuentaAdministradora() async {
  final usuario = FirebaseAuth.instance.currentUser;

  if (usuario == null) {
    throw Exception('No hay sesión iniciada.');
  }

  final uid = usuario.uid;

  debugPrint('UID ACTUAL: $uid');

  final documento = await FirebaseFirestore.instance
      .collection('administradores')
      .doc(uid)
      .get();

  debugPrint('DOCUMENTO EXISTE: ${documento.exists}');
  debugPrint('DATOS: ${documento.data()}');

  if (!documento.exists) {
    throw Exception('No existe el documento para el UID: $uid');
  }

  final activo = documento.data()?['activo'];

  debugPrint('VALOR ACTIVO: $activo');
  debugPrint('TIPO ACTIVO: ${activo.runtimeType}');

  return activo == true;
}
class _DialogoEliminarCuenta extends StatefulWidget {
  const _DialogoEliminarCuenta();

  @override
  State<_DialogoEliminarCuenta> createState() =>
      _DialogoEliminarCuentaState();
}

class _DialogoEliminarCuentaState
    extends State<_DialogoEliminarCuenta> {
  final TextEditingController _controlador =
      TextEditingController();

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Eliminar mi cuenta'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Esta acción eliminará tu cuenta y tus publicaciones '
            'de la comunidad. No podrás recuperar la cuenta.',
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _controlador,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Confirma tu contraseña',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
          onPressed: () {
            if (_controlador.text.isEmpty) return;

            Navigator.pop(
              context,
              _controlador.text,
            );
          },
          child: const Text('Continuar'),
        ),
      ],
    );
  }
}