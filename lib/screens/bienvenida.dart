import 'package:flutter/material.dart';
import 'navegacion.dart';
import 'pantallas.dart' show RegistroPantalla, InicioSesionPantalla;
import 'package:firebase_auth/firebase_auth.dart';
import '../services/objetivos_servicio.dart';

class BienvenidaPantalla extends StatelessWidget {
  const BienvenidaPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
              crossAxisAlignment: CrossAxisAlignment.center,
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
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Text(
                  'Pequeños pasos, grandes cambios',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),

                const Spacer(flex: 3),

                // INICIAR SESIÓN
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => InicioSesionPantalla(
                          onInicioExitoso: () async {
                            final usuario =
                                FirebaseAuth.instance.currentUser;

                            await objetivosServicio.cambiarEspacio(
                              usuario?.uid,
                            );

                            if (!context.mounted) return;

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    NavegacionPantalla(
                                  uid: FirebaseAuth
                                      .instance.currentUser?.uid,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                  child: const Text('Iniciar sesión'),
                ),

                const SizedBox(height: 12),

                // CREAR CUENTA
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RegistroPantalla(
                          onRegistroExitoso: () async {
                            final usuario =
                                FirebaseAuth.instance.currentUser;

                            await objetivosServicio.cambiarEspacio(
                              usuario?.uid,
                            );

                            if (!context.mounted) return;

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    NavegacionPantalla(
                                  uid: FirebaseAuth
                                      .instance.currentUser?.uid,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                  child: const Text('Crear cuenta'),
                ),

                const SizedBox(height: 15),

                // CONTINUAR COMO INVITADO
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const NavegacionPantalla(),
                      ),
                    );
                  },
                  child: const Text(
                    'Continuar como invitado',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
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