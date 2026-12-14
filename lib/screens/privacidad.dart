import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'emergencias.dart';

class PrivacidadPantalla extends StatelessWidget {
  const PrivacidadPantalla({super.key});

  static const Color verde = Color(0xFF21452C);
  static const Color fondo = Color(0xFFF8F8F5);
  static const Color lila = Color(0xFFEEEafa);
  Future<void> abrirCorreo(BuildContext context) async {
  final Uri correo = Uri(
    scheme: 'mailto',
    path: 'apoyopersonal.contacto@gmail.com',
    query: 'subject=${Uri.encodeComponent(
      'Contacto - Apoyo Personal',
    )}',
  );

  try {
    final abierto = await launchUrl(
      correo,
      mode: LaunchMode.externalApplication,
    );

    if (!abierto && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se pudo abrir el correo electrónico. '
            'Puedes escribirnos a '
            'apoyopersonal.contacto@gmail.com',
          ),
        ),
      );
    }
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se encontró una aplicación de correo disponible.',
          ),
        ),
      );
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        title: const Text('Información y privacidad'),
        backgroundColor: verde,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PRESENTACIÓN DEL PROYECTO
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: verde,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.health_and_safety_outlined,
                    color: Colors.white,
                    size: 65,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Apoyo Personal',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Versión 2',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Proyecto universitario de prevención '
                    'y bienestar personal',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // INFORMACIÓN ACADÉMICA
            _seccion(
              'Acerca del proyecto',
              'Apoyo Personal es una aplicación desarrollada '
              'como proyecto académico universitario, orientada '
              'a la prevención del consumo de sustancias, '
              'la promoción del bienestar personal y el '
              'seguimiento de objetivos individuales.\n\n'
              'Su propósito es proporcionar herramientas '
              'tecnológicas e información educativa que fomenten '
              'la conciencia, la responsabilidad, el respeto '
              'y la búsqueda de apoyo profesional.',
            ),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: lila,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.school_outlined, color: verde),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Información académica',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: verde,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  _dato(
                    'Desarrolladores',
                    'Mauricio Perales Cortés\n'
                    'José Helí Emanuel Rodriguez Flores',

                  ),

                  _dato(
                    'Institución educativa',
                    'Universidad Tecnológica del Norte '
                    'de Guanajuato (UTNG)',
                  ),

                  _dato(
                    'Programa educativo',
                    'Ingeniería en Tecnologías de la '
                    'Información e Innovación Digital',
                  ),

                  _dato(
                    'Lugar de origen del proyecto',
                    'San Miguel de Allende, Guanajuato, México',
                  ),

                  _dato(
                    'Naturaleza del proyecto',
                    'Académico, educativo y preventivo',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _seccion(
              'Naturaleza académica',
              'Apoyo Personal es un proyecto de desarrollo '
              'universitario. Su origen académico no implica '
              'que sea una aplicación oficial, certificada '
              'o avalada médicamente por la Universidad '
              'Tecnológica del Norte de Guanajuato.',
            ),

            // AVISO MÉDICO
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.orange.shade300,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.warning_amber_rounded,
                        color: Colors.orange.shade900,
                        size: 30,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Aviso importante sobre la salud',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange.shade900,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'El consumo problemático de sustancias '
                    'es un tema sensible que requiere atención '
                    'responsable, empatía, respeto y apoyo '
                    'profesional.\n\n'
                    'Apoyo Personal tiene fines exclusivamente '
                    'educativos, informativos y preventivos.\n\n'
                    'Esta aplicación no sustituye a las '
                    'instituciones médicas, psicológicas '
                    'o especializadas en adicciones.\n\n'
                    'No proporciona diagnósticos, tratamientos '
                    'médicos ni servicios profesionales de '
                    'atención de emergencias.\n\n'
                    'Si tú o alguien que conoces enfrenta '
                    'problemas relacionados con el consumo '
                    'de sustancias, busca orientación de '
                    'profesionales de la salud y apoyo de '
                    'personas de confianza.\n\n'
                    'Si eres menor de edad, solicita ayuda '
                    'a una persona adulta de confianza.\n\n'
                    'No retrases la búsqueda de atención '
                    'profesional por utilizar esta aplicación.',
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // EMERGENCIAS
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.red.shade200,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.emergency_outlined,
                    color: Colors.red.shade700,
                    size: 45,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '¿Necesitas ayuda inmediata?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Ante una posible intoxicación grave, '
                    'una emergencia médica o una situación '
                    'que ponga en peligro la vida de una '
                    'persona, llama inmediatamente al 911.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '911',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade700,
                    ),
                  ),
                  const Text(
                    'Número de emergencias en México',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const EmergenciasPantalla(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.emergency_outlined),
                      label: const Text(
                        'Consultar información de emergencias',
                        textAlign: TextAlign.center,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
            const Divider(),
            const SizedBox(height: 20),

            // PRIVACIDAD
            const Icon(
              Icons.privacy_tip_outlined,
              size: 45,
              color: verde,
            ),

            const SizedBox(height: 12),

            const Text(
              'Privacidad y protección de datos',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: verde,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'En Apoyo Personal reconocemos la importancia '
              'de proteger la información personal y sensible '
              'de quienes utilizan la aplicación.',
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 24),

            _seccion(
  '10. Derechos sobre tus datos personales',
  'Las personas usuarias tienen derecho a solicitar '
  'información sobre el tratamiento de sus datos '
  'personales y, cuando corresponda, ejercer sus '
  'derechos de acceso, rectificación, cancelación '
  'y oposición (ARCO).\n\n'
  'Correo de contacto para solicitudes de privacidad:\n\n'
  'apoyopersonal.contacto@gmail.com\n\n'
  'El procedimiento formal de atención de estas '
  'solicitudes deberá establecerse antes de la '
  'distribución pública.',
),
SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    onPressed: () => abrirCorreo(context),
    icon: const Icon(Icons.email_outlined),
    label: const Text(
      'Contactar con Apoyo Personal',
      textAlign: TextAlign.center,
    ),
    style: ElevatedButton.styleFrom(
      backgroundColor: verde,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(
        vertical: 16,
        horizontal: 12,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),
),

const SizedBox(height: 12),

const Text(
  'Este correo está destinado a consultas, soporte técnico '
  'y solicitudes de privacidad. No es un servicio de '
  'atención médica ni de emergencias. Evita enviar '
  'información médica sensible o contraseñas.',
  style: TextStyle(
    fontSize: 13,
    height: 1.5,
    color: Colors.black54,
  ),
),

const SizedBox(height: 24),

            _seccion(
              '2. Información que podemos recopilar',
              'Dependiendo de las funciones utilizadas, '
              'la aplicación puede tratar los siguientes datos:\n\n'
              '• Correo electrónico e identificador de usuario.\n\n'
              '• Alias del perfil anónimo.\n\n'
              '• Publicaciones y fechas de publicación.\n\n'
              '• Reportes y datos necesarios para su revisión.\n\n'
              '• Objetivos y seguimientos personales almacenados '
              'localmente en el dispositivo.\n\n'
              'La autenticación es gestionada mediante Firebase '
              'Authentication. La aplicación no almacena '
              'directamente las contraseñas.',
            ),

            _seccion(
              '3. Información sensible',
              'Los objetivos y seguimientos pueden revelar '
              'información relacionada con hábitos de consumo '
              'o situaciones personales.\n\n'
              'Esta información requiere especial cuidado. '
              'Evita compartir datos que permitan identificarte '
              'a ti o a otras personas dentro de la comunidad.',
            ),

            _seccion(
              '4. Finalidades del tratamiento',
              'La información se utiliza para:\n\n'
              '• Gestionar el registro y acceso a cuentas.\n\n'
              '• Administrar los perfiles anónimos.\n\n'
              '• Mostrar y moderar publicaciones.\n\n'
              '• Recibir y revisar reportes.\n\n'
              '• Gestionar objetivos y seguimientos personales.\n\n'
              '• Permitir la eliminación de cuentas y datos '
              'relacionados.\n\n'
              '• Mantener las funciones de la aplicación.',
            ),

            _seccion(
              '5. Almacenamiento de la información',
              'Los datos de autenticación y comunidad '
              'se gestionan mediante servicios de Firebase.\n\n'
              'Los objetivos y seguimientos personales se '
              'guardan localmente mediante almacenamiento '
              'seguro del dispositivo y actualmente no se '
              'sincronizan con Firestore.\n\n'
              'Las publicaciones aprobadas pueden ser '
              'consultadas por otras personas usuarias.',
            ),

            _seccion(
              '6. Proveedores tecnológicos',
              'Apoyo Personal utiliza servicios de Firebase, '
              'proporcionados por Google, para gestionar '
              'la autenticación y la información de la comunidad.\n\n'
              'Estos servicios pueden tratar información '
              'necesaria para su funcionamiento conforme '
              'a sus condiciones y políticas de privacidad.',
            ),

            _seccion(
              '7. Comunidad y moderación',
              'La comunidad busca promover un espacio de '
              'respeto y apoyo.\n\n'
              'Las publicaciones están sujetas a revisión '
              'y pueden ser reportadas cuando incumplan '
              'las reglas de convivencia.\n\n'
              'El uso de un alias no garantiza anonimato '
              'absoluto.\n\n'
              'No compartas nombres completos, domicilios, '
              'teléfonos, información médica identificable '
              'ni otros datos personales.',
            ),

            _seccion(
              '8. Protección de menores de edad',
              'La información educativa y las herramientas '
              'personales requieren un enfoque de protección '
              'especial cuando son utilizadas por menores '
              'de edad.\n\n'
              'Actualmente la aplicación no dispone de '
              'un mecanismo de verificación de edad.\n\n'
              'La participación en la comunidad está '
              'destinada a personas mayores de edad, '
              'aunque esta restricción todavía requiere '
              'medidas técnicas adicionales.\n\n'
              'Se recomienda que las personas menores '
              'de edad cuenten con orientación de sus '
              'representantes legales o de una persona '
              'adulta de confianza.',
            ),

            _seccion(
              '9. Conservación y eliminación de datos',
              'Los objetivos y seguimientos locales permanecen '
              'en el dispositivo hasta que se eliminen desde '
              'la aplicación o se borren sus datos locales.\n\n'
              'La función de eliminación de cuenta ejecuta '
              'un proceso para eliminar la cuenta de '
              'autenticación y los documentos relacionados '
              'que administra la aplicación.\n\n'
              'La eliminación no garantiza la desaparición '
              'inmediata de posibles registros técnicos '
              'o respaldos sujetos a las políticas del proveedor.',
            ),

            _seccion(
              '10. Derechos sobre tus datos personales',
              'Las personas usuarias tienen derecho a '
              'solicitar información sobre el tratamiento '
              'de sus datos personales y, cuando corresponda, '
              'ejercer sus derechos de acceso, rectificación, '
              'cancelación y oposición (ARCO).\n\n'
              'El procedimiento y canal formal de atención '
              'de estas solicitudes deberán establecerse '
              'antes de la distribución pública.',
            ),

            _seccion(
              '11. Seguridad de la información',
              'La aplicación utiliza mecanismos de '
              'autenticación y almacenamiento seguro para '
              'proteger determinadas funciones e información.\n\n'
              'Sin embargo, ningún sistema tecnológico '
              'puede garantizar seguridad absoluta frente '
              'a todos los riesgos.',
            ),

            _seccion(
              '12. Actualizaciones de privacidad',
              'La información sobre privacidad podrá '
              'actualizarse cuando se modifiquen las '
              'funciones de la aplicación, los datos '
              'tratados o las finalidades de su tratamiento.',
            ),

            const Divider(),
            const SizedBox(height: 20),

            // CRÉDITOS FINALES
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: verde,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Text(
                    'Apoyo Personal V2',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                      'Desarrollado por\n\n'
                      'Mauricio Perales Cortés\n'
                      'José Helí Emanuel Rodriguez Flores',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Proyecto académico universitario\n'
                    'UTNG · 2026',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Última actualización: 13 de diciembre de 2026',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  static Widget _dato(String titulo, String contenido) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: verde,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            contenido,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _seccion(String titulo, String contenido) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: verde,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            contenido,
            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}