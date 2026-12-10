import 'package:cloud_firestore/cloud_firestore.dart';

class AdministracionServicio {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Consultar todos los reportes.
  Stream<QuerySnapshot<Map<String, dynamic>>> obtenerReportes() {
    return _firestore
        .collection('reportes')
        .orderBy('fecha', descending: true)
        .snapshots();
  }

  // Consultar publicaciones pendientes de moderación.
  Stream<QuerySnapshot<Map<String, dynamic>>>
      obtenerPublicacionesPendientes() {
    return _firestore
        .collection('publicaciones')
        .where('estadoModeracion', isEqualTo: 'pendiente')
        .snapshots();
  }

  // Consultar una publicación reportada.
  Future<DocumentSnapshot<Map<String, dynamic>>> obtenerPublicacion(
    String publicacionId,
  ) {
    return _firestore
        .collection('publicaciones')
        .doc(publicacionId)
        .get();
  }

  // Cambiar el estado de moderación.
  Future<void> cambiarEstado(
    String publicacionId,
    String nuevoEstado,
  ) async {
    const estadosPermitidos = [
      'aprobada',
      'rechazada',
      'retirada',
    ];

    if (!estadosPermitidos.contains(nuevoEstado)) {
      throw Exception('Estado de moderación no válido.');
    }

    await _firestore
        .collection('publicaciones')
        .doc(publicacionId)
        .update({
      'estadoModeracion': nuevoEstado,
    });
  }

  // Marcar un reporte como revisado.
  Future<void> marcarReporteRevisado(String reporteId) async {
    await _firestore
        .collection('reportes')
        .doc(reporteId)
        .update({
      'estadoRevision': 'revisado',
    });
  }
}

final administracionServicio = AdministracionServicio();