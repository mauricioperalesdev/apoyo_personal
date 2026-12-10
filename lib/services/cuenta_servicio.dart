import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'objetivos_servicio.dart';

class CuentaServicio {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> eliminarCuenta(String contrasena) async {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      throw Exception('No hay una sesión iniciada.');
    }

    final correo = usuario.email;

    if (correo == null) {
      throw Exception('No se encontró el correo de la cuenta.');
    }

    final tieneContrasena = usuario.providerData.any(
      (proveedor) => proveedor.providerId == 'password',
    );

    if (!tieneContrasena) {
      throw Exception(
        'Esta cuenta necesita un método de verificación compatible.',
      );
    }

    // Reautenticar al usuario.
    final credencial = EmailAuthProvider.credential(
      email: correo,
      password: contrasena,
    );

    await usuario.reauthenticateWithCredential(credencial);

    final uid = usuario.uid;

    // Comprobar que no sea una cuenta administradora.
    final administrador = await _firestore
        .collection('administradores')
        .doc(uid)
        .get();

    if (administrador.exists) {
      throw Exception(
        'Esta cuenta tiene permisos de administración. '
        'Retira primero esos permisos desde Firebase Console.',
      );
    }

    // Consultar publicaciones privadas.
    final publicacionesPrivadas = await _firestore
        .collection('publicaciones_privadas')
        .where('autorUid', isEqualTo: uid)
        .get();

    // Consultar publicaciones antiguas.
    final publicacionesAntiguas = await _firestore
        .collection('publicaciones')
        .where('autorUid', isEqualTo: uid)
        .get();

    // Consultar reportes del usuario.
    final reportes = await _firestore
        .collection('reportes')
        .where('reportanteUid', isEqualTo: uid)
        .get();

    // ------------------------------------------
    // 1. PREPARAR PUBLICACIONES PÚBLICAS
    // ------------------------------------------

    final publicacionesPublicas = <
        String,
        DocumentReference<Map<String, dynamic>>
    >{};

    // Publicaciones de la estructura nueva.
    for (final documento in publicacionesPrivadas.docs) {
      final publicacion = _firestore
          .collection('publicaciones')
          .doc(documento.id);

      publicacionesPublicas[publicacion.path] = publicacion;
    }

    // Publicaciones de la estructura anterior.
    for (final documento in publicacionesAntiguas.docs) {
      publicacionesPublicas[documento.reference.path] =
          documento.reference;
    }

    // ------------------------------------------
    // 2. ELIMINAR PUBLICACIONES PÚBLICAS
    // ------------------------------------------

    await _eliminarDocumentos(
      publicacionesPublicas.values.toList(),
    );

    // ------------------------------------------
    // 3. ELIMINAR DOCUMENTOS PRIVADOS
    // ------------------------------------------

    final documentosPrivados = publicacionesPrivadas.docs
        .map((documento) => documento.reference)
        .toList();

    await _eliminarDocumentos(documentosPrivados);

    // ------------------------------------------
    // 4. ELIMINAR REPORTES
    // ------------------------------------------

    final documentosReportes = reportes.docs
        .map((documento) => documento.reference)
        .toList();

    await _eliminarDocumentos(documentosReportes);

    // ------------------------------------------
    // 5. ELIMINAR PERFIL
    // ------------------------------------------

    final perfil = _firestore
        .collection('usuarios')
        .doc(uid);

    await perfil.delete();

    // ------------------------------------------
    // 6. ELIMINAR DATOS LOCALES
    // ------------------------------------------

    await objetivosServicio.eliminarDatosLocalesDeCuenta(uid);

    // ------------------------------------------
    // 7. ELIMINAR CUENTA DE FIREBASE AUTH
    // ------------------------------------------

    await usuario.delete();
  }

  // Eliminar documentos en lotes de máximo 400.
  Future<void> _eliminarDocumentos(
    List<DocumentReference<Map<String, dynamic>>> documentos,
  ) async {
    for (var i = 0; i < documentos.length; i += 400) {
      final lote = _firestore.batch();

      final limite = (i + 400 < documentos.length)
          ? i + 400
          : documentos.length;

      for (var j = i; j < limite; j++) {
        lote.delete(documentos[j]);
      }

      await lote.commit();
    }
  }
}

final cuentaServicio = CuentaServicio();