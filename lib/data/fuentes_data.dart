const Map<String, String> fuentesOficiales = {
  // Instituciones oficiales.
  'Organización Mundial de la Salud (OMS).':
      'https://www.who.int/es',

  'Instituto Nacional sobre el Abuso de Drogas (NIDA).':
      'https://nida.nih.gov/es',

  'MedlinePlus.':
      'https://medlineplus.gov/spanish/',

  'Centros para el Control y la Prevención de Enfermedades (CDC).':
      'https://www.cdc.gov/spanish/',

  'Instituto Nacional sobre el Abuso del Alcohol y el Alcoholismo (NIAAA).':
      'https://www.niaaa.nih.gov/',

  'Comisión Nacional de Salud Mental y Adicciones (CONASAMA).':
      'https://www.gob.mx/conasama',

  // Referencias específicas sobre alcohol.
  'OMS - Alcohol y riesgos para la salud.':
      'https://www.who.int/es/news-room/fact-sheets/detail/alcohol',

  // Referencias específicas sobre tabaco.
  'OMS - Tabaco y nicotina.':
      'https://www.who.int/es/news-room/fact-sheets/detail/tobacco',

  // Referencias sobre intoxicaciones.
  'IMSS - Prevención y atención de intoxicaciones.':
      'https://www.imss.gob.mx/salud-en-linea/intoxicaciones',
};

// Obtener el enlace correspondiente a cada referencia.
String? obtenerEnlaceFuente(String nombre) {
  return fuentesOficiales[nombre.trim()];
}