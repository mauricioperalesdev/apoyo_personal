const Map<String, String> fuentesOficiales = {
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
};

String? obtenerEnlaceFuente(String nombre) {
  return fuentesOficiales[nombre.trim()];
}