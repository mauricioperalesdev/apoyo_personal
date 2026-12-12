class SustanciaInfo {
  final String nombre;
  final String descripcion;
  final String? imagen;
  final List<String> efectosCortoPlazo;
  final List<String> efectosLargoPlazo;
  final List<String> riesgos;
  final List<String> senalesDependencia;
  final List<String> senalesEmergencia;
  final List<String> recomendaciones;
  final List<String> fuentes;

  const SustanciaInfo({
    required this.nombre,
    required this.descripcion,
    this.imagen,
    required this.efectosCortoPlazo,
    required this.efectosLargoPlazo,
    required this.riesgos,
    required this.senalesDependencia,
    required this.senalesEmergencia,
    required this.recomendaciones,
    required this.fuentes,
  });
}

const Map<String, SustanciaInfo> sustanciasData = {
  'Alcohol': SustanciaInfo(
    nombre: 'Alcohol',
    imagen: 'assets/images/sustancias/alcohol.png',

    descripcion:
        'Es una sustancia psicoactiva que afecta al sistema '
        'nervioso central y puede generar dependencia.',

    efectosCortoPlazo: [
      'Alteración del juicio.',
      'Pérdida de coordinación.',
      'Náuseas y vómitos.',
      'Dificultad para concentrarse.',
      'Alteraciones de la memoria.',
    ],

    efectosLargoPlazo: [
      'Enfermedades del hígado.',
      'Problemas cardiovasculares.',
      'Deterioro de la memoria.',
      'Mayor riesgo de algunos tipos de cáncer.',
      'Dependencia física y psicológica.',
    ],

    riesgos: [
      'Accidentes y lesiones.',
      'Intoxicación alcohólica.',
      'Problemas familiares y sociales.',
      'Afectaciones a la salud mental.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Necesidad frecuente de consumir.',
      'Abandono de responsabilidades.',
      'Malestar al dejar de consumir.',
    ],

    senalesEmergencia: [
      'Pérdida de conciencia.',
      'Respiración lenta o irregular.',
      'Convulsiones.',
      'Dificultad para despertar.',
    ],

    recomendaciones: [
      'Buscar orientación médica y psicológica.',
      'Hablar con una persona de confianza.',
      'Consultar a un profesional antes de suspender '
          'el consumo si existe dependencia física.',
      'Ante una emergencia, llamar al 911.',
      'No dejar sola a una persona con signos de intoxicación.',
    ],

    fuentes: [
      'Organización Mundial de la Salud (OMS).',
      'MedlinePlus.',
      'Instituto Nacional sobre el Abuso del Alcohol '
          'y el Alcoholismo (NIAAA).',
    ],
  ),
  'Tabaco': SustanciaInfo(
    nombre: 'Tabaco',
    imagen: 'assets/images/sustancias/tabaco.png',

    descripcion:
        'El tabaco contiene nicotina, una sustancia que '
        'puede generar dependencia y afectar la salud.',

    efectosCortoPlazo: [
      'Aumento de la frecuencia cardíaca.',
      'Irritación de las vías respiratorias.',
      'Tos y molestias en la garganta.',
      'Mareos y náuseas.',
    ],

    efectosLargoPlazo: [
      'Enfermedades respiratorias crónicas.',
      'Mayor riesgo de cáncer.',
      'Enfermedades cardiovasculares.',
      'Daño pulmonar.',
      'Dependencia a la nicotina.',
    ],

    riesgos: [
      'Exposición de otras personas al humo.',
      'Disminución de la capacidad respiratoria.',
      'Problemas de salud bucal.',
      'Afectaciones al desarrollo cerebral en adolescentes.',
    ],

    senalesDependencia: [
      'Deseo frecuente de consumir tabaco.',
      'Dificultad para abandonar el consumo.',
      'Irritabilidad al dejar de consumir.',
      'Dificultad para concentrarse durante la abstinencia.',
    ],

    senalesEmergencia: [
      'Dificultad intensa para respirar.',
      'Dolor fuerte en el pecho.',
      'Pérdida de conciencia.',
      'Convulsiones.',
    ],

    recomendaciones: [
      'Buscar apoyo profesional para abandonar el consumo.',
      'Mantener espacios libres de humo.',
      'Solicitar apoyo a familiares o personas de confianza.',
      'Consultar a un profesional de salud.',
      'Llamar al 911 ante una emergencia.',
    ],

    fuentes: [
      'Organización Mundial de la Salud (OMS).',
      'MedlinePlus.',
      'Centros para el Control y la Prevención '
          'de Enfermedades (CDC).',
    ],
  ),
  'Marihuana': SustanciaInfo(
    nombre: 'Marihuana',
    imagen: 'assets/images/sustancias/marihuana.png',

    descripcion:
        'También conocida como cannabis, es una sustancia '
        'psicoactiva que puede afectar la memoria, la percepción '
        'y el funcionamiento del cerebro.',

    efectosCortoPlazo: [
      'Dificultad para concentrarse.',
      'Alteraciones de la memoria.',
      'Pérdida de coordinación.',
      'Ansiedad y desorientación.',
      'Aumento de la frecuencia cardíaca.',
    ],

    efectosLargoPlazo: [
      'Problemas de aprendizaje y memoria.',
      'Posible desarrollo de dependencia.',
      'Problemas respiratorios asociados al humo.',
      'Mayor riesgo de problemas de salud mental.',
    ],

    riesgos: [
      'Accidentes por alteraciones de la coordinación.',
      'Crisis de ansiedad o pánico.',
      'Afectaciones al desarrollo cerebral en adolescentes.',
      'Dificultades en el desempeño académico.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Continuar consumiendo pese a sus consecuencias.',
      'Irritabilidad durante la abstinencia.',
      'Alteraciones del sueño.',
      'Abandono de actividades habituales.',
    ],

    senalesEmergencia: [
      'Confusión intensa.',
      'Dolor fuerte en el pecho.',
      'Dificultad para respirar.',
      'Pérdida de conciencia.',
      'Convulsiones.',
    ],

    recomendaciones: [
      'Buscar orientación médica y psicológica.',
      'Hablar con una persona adulta de confianza.',
      'Solicitar apoyo especializado ante dificultades '
          'para abandonar el consumo.',
      'Llamar al 911 ante una emergencia.',
    ],

    fuentes: [
      'Instituto Nacional sobre el Abuso de Drogas (NIDA).',
      'MedlinePlus.',
      'Centros para el Control y la Prevención '
          'de Enfermedades (CDC).',
    ],
  ),
  'Cocaína': SustanciaInfo(
    nombre: 'Cocaína',
    imagen: 'assets/images/sustancias/cocaina.png',

    descripcion:
        'Es una sustancia estimulante que afecta al sistema '
        'nervioso central y puede provocar dependencia y '
        'complicaciones graves de salud.',

    efectosCortoPlazo: [
      'Aumento de la presión arterial.',
      'Alteraciones del ritmo cardíaco.',
      'Ansiedad e irritabilidad.',
      'Aumento de la temperatura corporal.',
      'Alteraciones del sueño.',
    ],

    efectosLargoPlazo: [
      'Enfermedades cardiovasculares.',
      'Problemas de memoria y concentración.',
      'Trastornos del sueño.',
      'Afectaciones a la salud mental.',
      'Desarrollo de dependencia.',
    ],

    riesgos: [
      'Infarto cardíaco.',
      'Accidente cerebrovascular.',
      'Intoxicación grave.',
      'Crisis de ansiedad.',
      'Complicaciones neurológicas.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Deseo persistente de consumir.',
      'Abandono de responsabilidades.',
      'Continuar consumiendo pese a las consecuencias.',
      'Cambios importantes en el estado de ánimo.',
    ],

    senalesEmergencia: [
      'Dolor intenso en el pecho.',
      'Dificultad para respirar.',
      'Convulsiones.',
      'Pérdida de conciencia.',
      'Temperatura corporal muy elevada.',
    ],

    recomendaciones: [
      'Buscar atención médica y psicológica especializada.',
      'Solicitar apoyo a una persona de confianza.',
      'Llamar inmediatamente al 911 ante señales de emergencia.',
      'No dejar sola a la persona afectada si es seguro acompañarla.',
      'Seguir las indicaciones del personal de emergencias.',
    ],

    fuentes: [
      'Instituto Nacional sobre el Abuso de Drogas (NIDA).',
      'MedlinePlus.',
    ],
  ),
  'Metanfetaminas': SustanciaInfo(
    nombre: 'Metanfetaminas',
    imagen: 'assets/images/sustancias/metanfetaminas.png',

    descripcion:
        'Son sustancias estimulantes que afectan al sistema '
        'nervioso central y pueden generar dependencia '
        'y graves problemas de salud.',

    efectosCortoPlazo: [
      'Aumento de la presión arterial.',
      'Alteraciones del ritmo cardíaco.',
      'Ansiedad e irritabilidad.',
      'Insomnio.',
      'Aumento de la temperatura corporal.',
    ],

    efectosLargoPlazo: [
      'Problemas cardiovasculares.',
      'Deterioro de la memoria.',
      'Problemas de salud bucal.',
      'Alteraciones del estado de ánimo.',
      'Trastornos del sueño.',
      'Dependencia.',
    ],

    riesgos: [
      'Complicaciones cardíacas.',
      'Accidente cerebrovascular.',
      'Paranoia y alucinaciones.',
      'Intoxicación grave.',
      'Afectaciones neurológicas.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Deseo persistente de consumir.',
      'Aislamiento social.',
      'Abandono de responsabilidades.',
      'Continuar consumiendo pese a sus consecuencias.',
    ],

    senalesEmergencia: [
      'Dolor intenso en el pecho.',
      'Temperatura corporal muy elevada.',
      'Convulsiones.',
      'Dificultad para respirar.',
      'Pérdida de conciencia.',
      'Confusión intensa.',
    ],

    recomendaciones: [
      'Buscar atención médica y psicológica especializada.',
      'Solicitar apoyo a una persona de confianza.',
      'Acudir a servicios especializados en adicciones.',
      'Llamar inmediatamente al 911 ante una emergencia.',
      'Seguir las indicaciones del personal médico.',
    ],

    fuentes: [
      'Instituto Nacional sobre el Abuso de Drogas (NIDA).',
      'MedlinePlus.',
    ],
  ),
  'Otras sustancias': SustanciaInfo(
    nombre: 'Otras sustancias',

    descripcion:
        'Existen otras sustancias psicoactivas que pueden '
        'afectar el funcionamiento del cerebro y del organismo. '
        'Sus consecuencias varían según la sustancia y '
        'las condiciones de salud de cada persona.',

    efectosCortoPlazo: [
      'Confusión y desorientación.',
      'Alteraciones de la coordinación.',
      'Náuseas y mareos.',
      'Cambios en el estado de ánimo.',
      'Alteraciones de la conciencia.',
    ],

    efectosLargoPlazo: [
      'Posible desarrollo de dependencia.',
      'Problemas de memoria y aprendizaje.',
      'Afectaciones a la salud mental.',
      'Posibles daños en diferentes órganos.',
      'Dificultades en las relaciones personales.',
    ],

    riesgos: [
      'Intoxicación accidental.',
      'Complicaciones respiratorias y cardiovasculares.',
      'Interacciones peligrosas entre sustancias.',
      'Complicaciones por sustancias de composición desconocida.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Abandono de actividades habituales.',
      'Continuar consumiendo pese a las consecuencias.',
      'Malestar al suspender el consumo.',
    ],

    senalesEmergencia: [
      'Pérdida de conciencia.',
      'Respiración irregular o ausente.',
      'Convulsiones.',
      'Dolor intenso en el pecho.',
      'Confusión intensa.',
    ],

    recomendaciones: [
      'Buscar orientación médica especializada.',
      'Solicitar apoyo a una persona adulta de confianza.',
      'Llamar inmediatamente al 911 ante una emergencia.',
      'No provocar el vómito ante una posible intoxicación.',
      'Seguir las indicaciones del personal de emergencias.',
    ],

    fuentes: [
      'Organización Mundial de la Salud (OMS).',
      'Instituto Nacional sobre el Abuso de Drogas (NIDA).',
      'MedlinePlus.',
    ],
  ),
};
