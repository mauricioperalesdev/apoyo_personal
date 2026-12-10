import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ComunidadServicio {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  bool get usuarioAutenticado => _auth.currentUser != null;

  String? get usuarioId => _auth.currentUser?.uid;

  String? get correoUsuario => _auth.currentUser?.email;

  Future<String?> obtenerAlias() async {
    final uid = usuarioId;

    if (uid == null) return null;

    final documento = await _firestore
        .collection('usuarios')
        .doc(uid)
        .get();

    if (!documento.exists) return null;

    return documento.data()?['alias'] as String?;
  }

  Future<void> crearPublicacion(String texto) async {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      throw Exception('Debes iniciar sesión para publicar.');
    }

    final contenido = texto.trim();

    if (contenido.isEmpty) {
      throw Exception('Escribe algo antes de publicar.');
    }

    if (contenido.length > 1000) {
      throw Exception(
        'La publicación no puede superar los 1000 caracteres.',
      );
    }

    final alias = await obtenerAlias();

    if (alias == null || alias.isEmpty) {
      throw Exception(
        'Primero debes configurar tu perfil anónimo.',
      );
    }

    final referenciaPublica =
        _firestore.collection('publicaciones').doc();

    final referenciaPrivada =
        _firestore.collection('publicaciones_privadas')
            .doc(referenciaPublica.id);

    final lote = _firestore.batch();

    lote.set(referenciaPublica, {
      'texto': contenido,
      'alias': alias,
      'fecha': FieldValue.serverTimestamp(),
      'estadoModeracion': 'pendiente',
    });

    lote.set(referenciaPrivada, {
      'autorUid': usuario.uid,
    });

    await lote.commit();
  }

  Future<void> reportarPublicacion(
    String publicacionId,
    String motivo,
  ) async {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      throw Exception('Debes iniciar sesión para reportar.');
    }

    final motivoLimpio = motivo.trim();

    if (motivoLimpio.isEmpty) {
      throw Exception('Selecciona un motivo para el reporte.');
    }

    final idReporte = '${usuario.uid}_$publicacionId';

    final referencia = _firestore
        .collection('reportes')
        .doc(idReporte);

    final reporteExistente = await referencia.get();

    if (reporteExistente.exists) {
      throw Exception(
        'Ya has reportado esta publicación.',
      );
    }

    final alias = await obtenerAlias();

    if (alias == null || alias.isEmpty) {
      throw Exception(
        'Primero debes configurar tu perfil anónimo.',
      );
    }

    await referencia.set({
      'publicacionId': publicacionId,
      'reportanteUid': usuario.uid,
      'motivo': motivoLimpio,
      'fecha': FieldValue.serverTimestamp(),
      'estadoRevision': 'pendiente',
    });
  }
}

final comunidadServicio = ComunidadServicio();