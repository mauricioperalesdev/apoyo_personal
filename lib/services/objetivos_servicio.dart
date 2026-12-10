import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/objetivo.dart';

class ObjetivosServicio {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  final List<Objetivo> _objetivos = [];
  final List<Seguimiento> _seguimientos = [];

  String? _espacioActual;
  Future<void>? _cambioEnCurso;
  int _version = 0;

  String get _claveObjetivos => 'objetivos_$_espacioActual';
  String get _claveSeguimientos => 'seguimientos_$_espacioActual';

  // Cambiar entre el almacenamiento de invitado y el de una cuenta.
  Future<void> cambiarEspacio(String? uid) async {

    final espacio = uid == null ? 'invitado' : 'cuenta_$uid';

    if (_espacioActual == espacio) {
      return _cambioEnCurso ?? Future.value();
    }

    _espacioActual = espacio;
    final version = ++_version;

    final proceso = _cargarDatos(espacio, version);
    _cambioEnCurso = proceso;
    try {
      await proceso;
    } finally {
      if (version == _version) {
        _cambioEnCurso = null;
      }
    }
  }

  // Cargar los datos del espacio correspondiente.
  Future<void> _cargarDatos(String espacio, int version) async {
    final claveObjetivos = 'objetivos_$espacio';
    final claveSeguimientos = 'seguimientos_$espacio';

    var objetivosGuardados = await _storage.read(
      key: claveObjetivos,
    );

    var seguimientosGuardados = await _storage.read(
      key: claveSeguimientos,
    );

    // Migrar los datos antiguos al espacio de invitado.
    if (espacio == 'invitado') {
      final objetivosAntiguos = await _storage.read(
        key: 'objetivos',
      );

      final seguimientosAntiguos = await _storage.read(
        key: 'seguimientos',
      );

      if (objetivosGuardados == null && objetivosAntiguos != null) {
        objetivosGuardados = objetivosAntiguos;

        await _storage.write(
          key: claveObjetivos,
          value: objetivosGuardados,
        );
      }

      if (seguimientosGuardados == null &&
          seguimientosAntiguos != null) {
        seguimientosGuardados = seguimientosAntiguos;

        await _storage.write(
          key: claveSeguimientos,
          value: seguimientosGuardados,
        );
      }

      await _storage.delete(key: 'objetivos');
      await _storage.delete(key: 'seguimientos');
    }

    if (version != _version) return;

    _objetivos.clear();
    _seguimientos.clear();

    if (objetivosGuardados != null) {
      final List<dynamic> datos = jsonDecode(objetivosGuardados);

      _objetivos.addAll(
        datos.map((dato) => Objetivo.fromJson(dato)),
      );
    }

    if (seguimientosGuardados != null) {
      final List<dynamic> datos = jsonDecode(seguimientosGuardados);

      _seguimientos.addAll(
        datos.map((dato) => Seguimiento.fromJson(dato)),
      );
    }
  }

  // Eliminar exclusivamente los datos locales de una cuenta.
  Future<void> eliminarDatosLocalesDeCuenta(String uid) async {
    await _storage.delete(key: 'objetivos_cuenta_$uid');
    await _storage.delete(key: 'seguimientos_cuenta_$uid');
  }

  // Guardar los datos.
  Future<void> _guardarDatos() async {
    await _storage.write(
      key: _claveObjetivos,
      value: jsonEncode(_objetivos.map((o) => o.toJson()).toList()),
    );

    await _storage.write(
      key: _claveSeguimientos,
      value: jsonEncode(_seguimientos.map((s) => s.toJson()).toList()),
    );
  }

  List<Objetivo> obtenerObjetivos() {
    return List.unmodifiable(_objetivos);
  }

  List<Objetivo> obtenerPorEstado(EstadoObjetivo estado) {
    return _objetivos
        .where((objetivo) => objetivo.estado == estado)
        .toList();
  }

  Future<void> crearObjetivo(Objetivo objetivo) async {
    _objetivos.add(objetivo);
    await _guardarDatos();
  }

  Objetivo? obtenerPorId(String id) {
    try {
      return _objetivos.firstWhere((objetivo) => objetivo.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<bool> registrarSeguimiento(Seguimiento seguimiento) async {
    final existe = _seguimientos.any(
      (registro) =>
          registro.objetivoId == seguimiento.objetivoId &&
          registro.fecha.year == seguimiento.fecha.year &&
          registro.fecha.month == seguimiento.fecha.month &&
          registro.fecha.day == seguimiento.fecha.day,
    );

    if (existe) return false;

    _seguimientos.add(seguimiento);
    await _guardarDatos();

    return true;
  }

  List<Seguimiento> obtenerSeguimientos(String objetivoId) {
    return _seguimientos
        .where((registro) => registro.objetivoId == objetivoId)
        .toList();
  }

  int contarSeguimientos(String objetivoId) {
    return _seguimientos
        .where(
          (registro) =>
              registro.objetivoId == objetivoId &&
              registro.resultado == ResultadoSeguimiento.sinConsumo,
        )
        .length;
  }

  double calcularAvance(String objetivoId, int duracion) {
    if (duracion <= 0) return 0;

    final avance = contarSeguimientos(objetivoId) / duracion;
    return avance.clamp(0.0, 1.0);
  }

  Future<void> cambiarEstado(
    String id,
    EstadoObjetivo nuevoEstado,
  ) async {
    final indice = _objetivos.indexWhere(
      (objetivo) => objetivo.id == id,
    );

    if (indice == -1) return;

    final anterior = _objetivos[indice];

    _objetivos[indice] = Objetivo(
      id: anterior.id,
      sustancia: anterior.sustancia,
      tipo: anterior.tipo,
      fechaInicio: anterior.fechaInicio,
      fechaFin: anterior.fechaFin,
      estado: nuevoEstado,
    );

    await _guardarDatos();
  }
}

final objetivosServicio = ObjetivosServicio();