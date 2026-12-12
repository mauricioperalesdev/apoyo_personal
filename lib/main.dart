import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';
import 'screens/bienvenida.dart';
import 'screens/navegacion.dart';
import 'services/objetivos_servicio.dart';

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
      title: 'Apoyo Personal',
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

  Future<void>? _cargaDatos;
  String? _uidActual;

  @override
  void initState() {
    super.initState();

    _estadoAutenticacion =
        FirebaseAuth.instance.authStateChanges();
  }

  Future<void> _prepararEspacio(String? uid) {
    if (_cargaDatos == null || _uidActual != uid) {
      _uidActual = uid;
      _cargaDatos = objetivosServicio.cambiarEspacio(uid);
    }

    return _cargaDatos!;
  }

  Widget pantallaCarga() {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(
          color: Color(0xFF21452C),
        ),
      ),
    );
  }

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
              return NavegacionPantalla(
                key: ValueKey(usuario.uid),
                uid: usuario.uid,
              );
            }

            return const BienvenidaPantalla();
          },
        );
      },
    );
  }
}