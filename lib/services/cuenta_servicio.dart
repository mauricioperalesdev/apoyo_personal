import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'objetivos_servicio.dart';

class CuentaServicio {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<void> eliminarCuenta(String contrasena) async {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      throw Exception('No hay una sesión iniciada.');
    }

    final correo = usuario.email;

    if (correo == null) {
      throw Exception(
        'No se encontró el correo de la cuenta.',
      );
    }

    final tieneContrasena = usuario.providerData.any(
      (proveedor) => proveedor.providerId == 'password',
    );

    if (!tieneContrasena) {
      throw Exception(
        'Esta cuenta necesita un método de verificación compatible.',
      );
    }

    // 1. REAUTENTICAR AL USUARIO

    final credencial = EmailAuthProvider.credential(
      email: correo,
      password: contrasena,
    );

    await usuario.reauthenticateWithCredential(
      credencial,
    );

    final uid = usuario.uid;

    // 2. COMPROBAR PERMISOS ADMINISTRATIVOS

    final administrador = await _firestore
        .collection('administradores')
        .doc(uid)
        .get(const GetOptions(source: Source.server));

    if (administrador.exists) {
      throw Exception(
        'Esta cuenta tiene permisos de administración. '
        'Retira primero esos permisos desde Firebase Console.',
      );
    }

    // 3. ELIMINAR PERFIL Y DATOS DE PROTECCIÓN

    final perfil = _firestore
        .collection('usuarios')
        .doc(uid);

    final proteccion = _firestore
        .collection('proteccion_usuarios')
        .doc(uid);

    final lote = _firestore.batch();

    lote.delete(perfil);
    lote.delete(proteccion);

    await lote.commit();

    // 4. ELIMINAR DATOS LOCALES DE LA CUENTA

    await objetivosServicio.eliminarDatosLocalesDeCuenta(
      uid,
    );

    // 5. ELIMINAR CUENTA DE FIREBASE AUTHENTICATION

    await usuario.delete();
  }
}

final cuentaServicio = CuentaServicio();