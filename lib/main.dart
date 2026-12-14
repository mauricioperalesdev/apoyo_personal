import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';
import 'screens/bienvenida.dart';
import 'screens/navegacion.dart';
import 'screens/completar_registro.dart';
import 'services/objetivos_servicio.dart';
import 'services/proteccion_servicio.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const ApoyoPersonal());
}

class ApoyoPersonal extends StatelessWidget {
  const ApoyoPersonal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apoyo Personal V2',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF21452C),
        ),
      ),
      home: const PantallaInicial(),
    );
  }
}

class PantallaInicial extends StatefulWidget {
  const PantallaInicial({super.key});

  @override
  State<PantallaInicial> createState() =>
      _PantallaInicialState();
}

class _PantallaInicialState extends State<PantallaInicial> {
  late final Stream<User?> _estadoAutenticacion;

  final _proteccionServicio = ProteccionServicio();

  Future<void>? _cargaDatos;
  String? _uidActual;

  Future<EstadoDeclaracionEdad>? _comprobacionEdad;
  String? _uidComprobado;

  @override
  void initState() {
    super.initState();

    _estadoAutenticacion =
        FirebaseAuth.instance.authStateChanges();
  }

  // PREPARAR ALMACENAMIENTO LOCAL

  Future<void> _prepararEspacio(String? uid) {
    if (_cargaDatos == null || _uidActual != uid) {
      _uidActual = uid;

      _comprobacionEdad = null;
      _uidComprobado = null;

      _cargaDatos = objetivosServicio.cambiarEspacio(uid);
    }

    return _cargaDatos!;
  }

  // COMPROBAR DECLARACIÓN DE EDAD

  Future<EstadoDeclaracionEdad> _comprobarEdad(
    String uid,
  ) {
    if (_comprobacionEdad == null ||
        _uidComprobado != uid) {
      _uidComprobado = uid;

      _comprobacionEdad =
          _proteccionServicio.comprobarDeclaracionEdad(uid);
    }

    return _comprobacionEdad!;
  }

  // VOLVER A COMPROBAR EL REGISTRO

  void _reintentarComprobacion(String uid) {
    if (!mounted ||
        FirebaseAuth.instance.currentUser?.uid != uid) {
      return;
    }

    setState(() {
      _uidComprobado = uid;

      _comprobacionEdad =
          _proteccionServicio.comprobarDeclaracionEdad(uid);
    });
  }

  // PANTALLA DE CARGA

  Widget pantallaCarga() {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(
          color: Color(0xFF21452C),
        ),
      ),
    );
  }

  // PANTALLA DE ERROR DE COMPROBACIÓN

  Widget pantallaErrorEdad(String uid) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.cloud_off_outlined,
                  size: 75,
                  color: Color(0xFF21452C),
                ),

                const SizedBox(height: 20),

                const Text(
                  'No se pudo comprobar tu registro',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  'Puedes reintentar la comprobación o '
                  'continuar utilizando las funciones '
                  'personales de la aplicación. '
                  'El acceso a la comunidad seguirá restringido.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 24),

                ElevatedButton.icon(
                  onPressed: () {
                    _reintentarComprobacion(uid);
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reintentar'),
                ),

                const SizedBox(height: 12),

                TextButton(
                  onPressed: () {
                    if (FirebaseAuth.instance.currentUser?.uid
                        != uid) {
                      return;
                    }

                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => NavegacionPantalla(
                          key: ValueKey(uid),
                          uid: uid,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Continuar con funciones personales',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // COMPROBAR REGISTRO DEL USUARIO

  Widget comprobarRegistro(User usuario) {
    return FutureBuilder<EstadoDeclaracionEdad>(
      future: _comprobarEdad(usuario.uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return pantallaCarga();
        }

        if (snapshot.hasError) {
          return pantallaErrorEdad(usuario.uid);
        }

        switch (snapshot.data) {
          case EstadoDeclaracionEdad.registrada:
            return NavegacionPantalla(
              key: ValueKey(usuario.uid),
              uid: usuario.uid,
            );

          case EstadoDeclaracionEdad.pendiente:
            return CompletarRegistroPantalla(
              key: ValueKey(usuario.uid),
              onRegistroCompletado: () {
                _reintentarComprobacion(usuario.uid);
              },
            );

          case EstadoDeclaracionEdad.error:
          case null:
            return pantallaErrorEdad(usuario.uid);
        }
      },
    );
  }

  // CONTROL PRINCIPAL DE AUTENTICACIÓN

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _estadoAutenticacion,
      builder: (context, snapshot) {
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return pantallaCarga();
        }

        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(
              child: Text(
                'No se pudo comprobar la sesión.',
              ),
            ),
          );
        }

        final usuario = snapshot.data;

        return FutureBuilder<void>(
          future: _prepararEspacio(usuario?.uid),
          builder: (context, carga) {
            if (carga.connectionState ==
                ConnectionState.waiting) {
              return pantallaCarga();
            }

            if (carga.hasError) {
              return const Scaffold(
                body: Center(
                  child: Text(
                    'No se pudieron cargar tus datos.',
                  ),
                ),
              );
            }

            if (usuario != null) {
              return comprobarRegistro(usuario);
            }

            return const BienvenidaPantalla();
          },
        );
      },
    );
  }
}
