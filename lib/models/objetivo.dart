enum TipoObjetivo {
  predeterminado,
  personalizado,
}

enum EstadoObjetivo {
  enCurso,
  completado,
  interrumpido,
}

enum ResultadoSeguimiento {
  sinConsumo,
  huboConsumo,
}

class Objetivo {
  final String id;
  final String sustancia;
  final TipoObjetivo tipo;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final EstadoObjetivo estado;

  Objetivo({
    required this.id,
    required this.sustancia,
    required this.tipo,
    required this.fechaInicio,
    required this.fechaFin,
    this.estado = EstadoObjetivo.enCurso,
  });

  int get duracion {
    return fechaFin.difference(fechaInicio).inDays;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sustancia': sustancia,
      'tipo': tipo.name,
      'fechaInicio': fechaInicio.toIso8601String(),
      'fechaFin': fechaFin.toIso8601String(),
      'estado': estado.name,
    };
  }

  factory Objetivo.fromJson(Map<String, dynamic> json) {
    return Objetivo(
      id: json['id'],
      sustancia: json['sustancia'],
      tipo: TipoObjetivo.values.byName(json['tipo']),
      fechaInicio: DateTime.parse(json['fechaInicio']),
      fechaFin: DateTime.parse(json['fechaFin']),
      estado: EstadoObjetivo.values.byName(json['estado']),
    );
  }
}

class Seguimiento {
  final String objetivoId;
  final DateTime fecha;
  final ResultadoSeguimiento resultado;

  Seguimiento({
    required this.objetivoId,
    required this.fecha,
    required this.resultado,
  });

  Map<String, dynamic> toJson() {
    return {
      'objetivoId': objetivoId,
      'fecha': fecha.toIso8601String(),
      'resultado': resultado.name,
    };
  }

  factory Seguimiento.fromJson(Map<String, dynamic> json) {
    return Seguimiento(
      objetivoId: json['objetivoId'],
      fecha: DateTime.parse(json['fecha']),
      resultado: ResultadoSeguimiento.values.byName(
        json['resultado'],
      ),
    );
  }
}