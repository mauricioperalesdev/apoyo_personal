import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Estados de la declaración de edad.
enum EstadoDeclaracionEdad {
  registrada,
  pendiente,
  error,
}

class ProteccionServicio {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  // Colección de protección de usuarios.
  CollectionReference<Map<String, dynamic>> get _coleccion =>
      _firestore.collection('proteccion_usuarios');

  // GUARDAR DECLARACIÓN DE EDAD

  Future<void> guardarDeclaracionEdad(String grupoEdad) async {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      throw Exception('No hay una sesión iniciada.');
    }

    if (grupoEdad != 'menor' && grupoEdad != 'adulto') {
      throw ArgumentError('Grupo de edad no válido.');
    }

    final referencia = _coleccion.doc(usuario.uid);

    await _firestore.runTransaction((transaccion) async {
      final documento = await transaccion.get(referencia);

      // Si ya existe una declaración válida,
      // no volver a crearla ni modificarla.
      if (documento.exists) {
        final edadRegistrada =
            documento.data()?['grupoEdad'];

        if (edadRegistrada == 'menor' ||
            edadRegistrada == 'adulto') {
          return;
        }

        throw StateError(
          'La declaración existente no es válida.',
        );
      }

      transaccion.set(referencia, {
        'grupoEdad': grupoEdad,
        'declaradoEn': FieldValue.serverTimestamp(),
        'comunidadAutorizada': false,
      });
    });
  }

  // COMPROBAR ESTADO DE LA DECLARACIÓN

  Future<EstadoDeclaracionEdad> comprobarDeclaracionEdad(
    String uid,
  ) async {
    final usuario = _auth.currentUser;

    if (usuario == null || usuario.uid != uid) {
      return EstadoDeclaracionEdad.error;
    }

    try {
      final documento = await _coleccion
          .doc(uid)
          .get(const GetOptions(source: Source.server));

      if (_auth.currentUser?.uid != uid) {
        return EstadoDeclaracionEdad.error;
      }

      if (!documento.exists) {
        return EstadoDeclaracionEdad.pendiente;
      }

      final datos = documento.data();

      final grupoEdad = datos?['grupoEdad'];

      if (grupoEdad == 'menor' ||
          grupoEdad == 'adulto') {
        return EstadoDeclaracionEdad.registrada;
      }

      return EstadoDeclaracionEdad.error;

    } catch (_) {
      return EstadoDeclaracionEdad.error;
    }
  }

  // CONSULTAR GRUPO DE EDAD

  Future<String?> obtenerGrupoEdad() async {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      return null;
    }

    try {
      final documento = await _coleccion
          .doc(usuario.uid)
          .get(const GetOptions(source: Source.server));

      if (_auth.currentUser?.uid != usuario.uid) {
        return null;
      }

      final grupoEdad = documento.data()?['grupoEdad'];

      if (grupoEdad == 'menor' ||
          grupoEdad == 'adulto') {
        return grupoEdad as String;
      }

      return null;

    } catch (_) {
      return null;
    }
  }

  // COMPROBAR AUTORIZACIÓN PARA LA COMUNIDAD

  Future<bool> puedeAccederComunidad() async {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      return false;
    }

    try {
      final documento = await _coleccion
          .doc(usuario.uid)
          .get(const GetOptions(source: Source.server));

      if (_auth.currentUser?.uid != usuario.uid) {
        return false;
      }

      if (!documento.exists) {
        return false;
      }

      final datos = documento.data();

      if (datos == null) {
        return false;
      }

      return datos['grupoEdad'] == 'adulto' &&
          datos['comunidadAutorizada'] == true;

    } catch (_) {
      return false;
    }
  }
}