import 'sustancias_data.dart';

const Map<String, SustanciaInfo> otrasSustanciasData = {
  'Opioides': SustanciaInfo(
    nombre: 'Opioides',

    descripcion:
        'Son sustancias que actúan sobre el sistema nervioso. '
        'Algunos opioides tienen aplicaciones médicas bajo '
        'supervisión profesional, pero su uso indebido puede '
        'provocar dependencia e intoxicaciones graves.',

    efectosCortoPlazo: [
      'Somnolencia.',
      'Náuseas y vómitos.',
      'Confusión.',
      'Disminución de la capacidad de atención.',
      'Alteraciones de la respiración.',
    ],

    efectosLargoPlazo: [
      'Dependencia física.',
      'Estreñimiento persistente.',
      'Alteraciones del sueño.',
      'Problemas en las actividades cotidianas.',
    ],

    riesgos: [
      'Intoxicación grave.',
      'Depresión respiratoria.',
      'Pérdida de conciencia.',
      'Sobredosis potencialmente mortal.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Continuar consumiendo pese a las consecuencias.',
      'Abandono de responsabilidades.',
      'Malestar al suspender el consumo.',
      'Ansiedad e inquietud durante la abstinencia.',
    ],

    senalesEmergencia: [
      'Respiración lenta o ausente.',
      'Imposibilidad de despertar a la persona.',
      'Pérdida de conciencia.',
      'Labios o uñas con coloración azulada o grisácea.',
    ],

    recomendaciones: [
      'Buscar atención médica especializada.',
      'Evitar la automedicación.',
      'Solicitar apoyo a una persona adulta de confianza.',
      'Llamar inmediatamente al 911 ante una emergencia.',
      'Seguir las indicaciones del personal de emergencias.',
      'No abandonar un tratamiento médico sin consultar '
          'a un profesional.',
    ],

    fuentes: [
      'Organización Mundial de la Salud (OMS).',
      'Instituto Nacional sobre el Abuso de Drogas (NIDA).',
      'MedlinePlus.',
    ],
  ),
    'Inhalantes': SustanciaInfo(
    nombre: 'Inhalantes',

    descripcion:
        'Son sustancias cuyos vapores pueden afectar el '
        'sistema nervioso y otros órganos. Su exposición '
        'indebida puede provocar intoxicaciones graves '
        'y daños permanentes en la salud.',

    efectosCortoPlazo: [
      'Mareos y desorientación.',
      'Dolor de cabeza.',
      'Náuseas y vómitos.',
      'Pérdida de coordinación.',
      'Confusión.',
    ],

    efectosLargoPlazo: [
      'Daños en el sistema nervioso.',
      'Problemas de memoria y concentración.',
      'Daños en el hígado y los riñones.',
      'Problemas respiratorios.',
      'Posible desarrollo de dependencia.',
    ],

    riesgos: [
      'Intoxicación grave.',
      'Alteraciones del ritmo cardíaco.',
      'Daño cerebral.',
      'Complicaciones respiratorias.',
      'Paro cardíaco.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Abandono de actividades habituales.',
      'Continuar consumiendo pese a las consecuencias.',
      'Irritabilidad y ansiedad durante la abstinencia.',
    ],

    senalesEmergencia: [
      'Pérdida de conciencia.',
      'Dificultad para respirar.',
      'Convulsiones.',
      'Dolor intenso en el pecho.',
      'Confusión intensa.',
    ],

    recomendaciones: [
      'Evitar la exposición a vapores peligrosos.',
      'Buscar orientación médica especializada.',
      'Solicitar apoyo a una persona adulta de confianza.',
      'Llamar inmediatamente al 911 ante una emergencia.',
      'Evitar exponerse al peligro al intentar ayudar.',
      'Seguir las indicaciones del personal de emergencias.',
    ],

    fuentes: [
      'Instituto Nacional sobre el Abuso de Drogas (NIDA).',
      'MedlinePlus.',
    ],
  ),
    'Alucinógenos': SustanciaInfo(
    nombre: 'Alucinógenos',

    descripcion:
        'Son sustancias psicoactivas que pueden alterar '
        'la percepción, el pensamiento y las emociones. '
        'Pueden provocar complicaciones psicológicas '
        'y poner en riesgo la seguridad de las personas.',

    efectosCortoPlazo: [
      'Alteraciones de la percepción.',
      'Confusión y desorientación.',
      'Ansiedad intensa.',
      'Dificultad para tomar decisiones.',
      'Alteraciones de la frecuencia cardíaca.',
    ],

    efectosLargoPlazo: [
      'Posibles alteraciones persistentes de la percepción.',
      'Problemas de ansiedad.',
      'Dificultades emocionales.',
      'Posible agravamiento de problemas de salud mental.',
    ],

    riesgos: [
      'Crisis de pánico.',
      'Accidentes y lesiones.',
      'Episodios de confusión intensa.',
      'Complicaciones psicológicas.',
      'Intoxicación por sustancias de composición desconocida.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Continuar consumiendo pese a las consecuencias.',
      'Abandono de responsabilidades.',
      'Deseo persistente de consumir.',
    ],

    senalesEmergencia: [
      'Pérdida de conciencia.',
      'Convulsiones.',
      'Dificultad para respirar.',
      'Confusión o agitación intensa.',
      'Comportamiento que pone en peligro a la persona.',
    ],

    recomendaciones: [
      'Buscar orientación médica y psicológica.',
      'Solicitar apoyo a una persona adulta de confianza.',
      'Evitar la automedicación.',
      'Llamar al 911 ante una emergencia.',
      'Seguir las indicaciones del personal de emergencias.',
    ],

    fuentes: [
      'Instituto Nacional sobre el Abuso de Drogas (NIDA).',
      'MedlinePlus.',
    ],
  ),
    'Sedantes': SustanciaInfo(
    nombre: 'Sedantes',

    descripcion:
        'Son sustancias que disminuyen la actividad del '
        'sistema nervioso central. Algunos sedantes tienen '
        'aplicaciones médicas, pero su uso indebido puede '
        'provocar dependencia y complicaciones graves.',

    efectosCortoPlazo: [
      'Somnolencia.',
      'Confusión y desorientación.',
      'Dificultad para concentrarse.',
      'Alteraciones de la coordinación.',
      'Problemas de memoria.',
    ],

    efectosLargoPlazo: [
      'Posible desarrollo de dependencia.',
      'Problemas de memoria y concentración.',
      'Alteraciones del sueño.',
      'Dificultades en las actividades cotidianas.',
    ],

    riesgos: [
      'Intoxicación grave.',
      'Complicaciones respiratorias.',
      'Accidentes y lesiones.',
      'Síndrome de abstinencia grave.',
      'Pérdida de conciencia.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Continuar consumiendo pese a las consecuencias.',
      'Ansiedad e irritabilidad.',
      'Malestar al suspender el consumo.',
      'Alteraciones del sueño durante la abstinencia.',
    ],

    senalesEmergencia: [
      'Respiración lenta o irregular.',
      'Pérdida de conciencia.',
      'Dificultad para despertar.',
      'Convulsiones.',
      'Confusión intensa.',
    ],

    recomendaciones: [
      'Evitar la automedicación.',
      'Buscar atención médica especializada.',
      'Solicitar apoyo a una persona adulta de confianza.',
      'No suspender bruscamente un tratamiento sin '
          'consultar a un profesional de salud.',
      'Llamar inmediatamente al 911 ante una emergencia.',
      'Seguir las indicaciones del personal de emergencias.',
    ],

    fuentes: [
      'Instituto Nacional sobre el Abuso de Drogas (NIDA).',
      'MedlinePlus.',
    ],
  ),
    'Estimulantes': SustanciaInfo(
    nombre: 'Estimulantes',

    descripcion:
        'Son sustancias que afectan la actividad del '
        'sistema nervioso central. Su uso indebido puede '
        'provocar complicaciones cardiovasculares, '
        'neurológicas y psicológicas.',

    efectosCortoPlazo: [
      'Aumento de la presión arterial.',
      'Alteraciones del ritmo cardíaco.',
      'Ansiedad e irritabilidad.',
      'Dolor de cabeza.',
      'Alteraciones del sueño.',
    ],

    efectosLargoPlazo: [
      'Problemas cardiovasculares.',
      'Trastornos del sueño.',
      'Alteraciones del estado de ánimo.',
      'Problemas de concentración.',
      'Posible desarrollo de dependencia.',
    ],

    riesgos: [
      'Intoxicación grave.',
      'Complicaciones cardíacas.',
      'Accidente cerebrovascular.',
      'Crisis de ansiedad.',
      'Complicaciones neurológicas.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Deseo persistente de consumir.',
      'Abandono de responsabilidades.',
      'Continuar consumiendo pese a las consecuencias.',
      'Fatiga y alteraciones emocionales durante la abstinencia.',
    ],

    senalesEmergencia: [
      'Dolor intenso en el pecho.',
      'Dificultad para respirar.',
      'Temperatura corporal muy elevada.',
      'Convulsiones.',
      'Pérdida de conciencia.',
    ],

    recomendaciones: [
      'Buscar atención médica especializada.',
      'Evitar la automedicación.',
      'Solicitar apoyo a una persona adulta de confianza.',
      'Respetar las indicaciones de los tratamientos médicos.',
      'Llamar inmediatamente al 911 ante una emergencia.',
      'Seguir las indicaciones del personal de emergencias.',
    ],

    fuentes: [
      'Instituto Nacional sobre el Abuso de Drogas (NIDA).',
      'MedlinePlus.',
    ],
  ),
    'Sustancias sintéticas': SustanciaInfo(
    nombre: 'Sustancias sintéticas',

    descripcion:
        'Son sustancias elaboradas mediante procesos químicos. '
        'Algunas sustancias psicoactivas sintéticas pueden '
        'presentar composiciones desconocidas y provocar '
        'consecuencias impredecibles para la salud.',

    efectosCortoPlazo: [
      'Confusión y desorientación.',
      'Ansiedad intensa.',
      'Náuseas y vómitos.',
      'Alteraciones del ritmo cardíaco.',
      'Alteraciones de la conciencia.',
    ],

    efectosLargoPlazo: [
      'Posibles daños neurológicos.',
      'Problemas cardiovasculares.',
      'Alteraciones de la salud mental.',
      'Posible desarrollo de dependencia.',
      'Problemas de memoria y concentración.',
    ],

    riesgos: [
      'Intoxicación grave.',
      'Complicaciones por composiciones desconocidas.',
      'Daños en diferentes órganos.',
      'Complicaciones respiratorias.',
      'Reacciones adversas impredecibles.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Abandono de actividades habituales.',
      'Continuar consumiendo pese a las consecuencias.',
      'Malestar al suspender el consumo.',
    ],

    senalesEmergencia: [
      'Pérdida de conciencia.',
      'Convulsiones.',
      'Dificultad para respirar.',
      'Dolor intenso en el pecho.',
      'Confusión o agitación intensa.',
    ],

    recomendaciones: [
      'Evitar el consumo de sustancias desconocidas.',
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
    'Medicamentos de uso indebido': SustanciaInfo(
    nombre: 'Medicamentos de uso indebido',

    descripcion:
        'Los medicamentos están destinados a prevenir, tratar '
        'o controlar problemas de salud. Su uso sin orientación '
        'profesional puede provocar reacciones adversas, '
        'intoxicaciones y, en algunos casos, dependencia.',

    efectosCortoPlazo: [
      'Náuseas y mareos.',
      'Confusión y desorientación.',
      'Reacciones adversas.',
      'Alteraciones del estado de conciencia.',
      'Problemas de coordinación.',
    ],

    efectosLargoPlazo: [
      'Posibles daños en el hígado y los riñones.',
      'Complicaciones de enfermedades existentes.',
      'Alteraciones de la salud mental.',
      'Posible desarrollo de dependencia.',
      'Problemas en las actividades cotidianas.',
    ],

    riesgos: [
      'Intoxicación accidental.',
      'Interacciones peligrosas entre medicamentos.',
      'Reacciones alérgicas graves.',
      'Complicaciones respiratorias y cardiovasculares.',
      'Sobredosis.',
    ],

    senalesDependencia: [
      'Dificultad para controlar el consumo.',
      'Preocupación constante por consumir.',
      'Continuar consumiendo pese a las consecuencias.',
      'Abandono de responsabilidades.',
      'Malestar al suspender determinados medicamentos.',
    ],

    senalesEmergencia: [
      'Pérdida de conciencia.',
      'Dificultad para respirar.',
      'Convulsiones.',
      'Confusión intensa.',
      'Hinchazón de la cara o la garganta.',
    ],

    recomendaciones: [
      'Evitar la automedicación.',
      'Seguir las indicaciones de los profesionales de salud.',
      'No compartir medicamentos recetados.',
      'Consultar a un profesional antes de modificar '
          'o suspender un tratamiento.',
      'Solicitar apoyo a una persona adulta de confianza.',
      'Llamar inmediatamente al 911 ante una emergencia.',
      'No provocar el vómito ante una posible intoxicación.',
    ],

    fuentes: [
      'Organización Mundial de la Salud (OMS).',
      'MedlinePlus.',
      'Instituto Nacional sobre el Abuso de Drogas (NIDA).',
    ],
  ),
};