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
class PantallaInicial extends StatelessWidget {
  const PantallaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: Color(0xFF21452C),
              ),
            ),
          );
        }

        final usuario = snapshot.data;

        return FutureBuilder<void>(
          future: objetivosServicio.cambiarEspacio(usuario?.uid),
          builder: (context, carga) {
            if (carga.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF21452C),
                  ),
                ),
              );
            }

            if (carga.hasError) {
              return const Scaffold(
                body: Center(
                  child: Text('No se pudieron cargar tus datos.'),
                ),
              );
            }

            if (usuario != null) {
  return NavegacionPantalla(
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