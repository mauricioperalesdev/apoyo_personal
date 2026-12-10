import 'package:flutter/material.dart';

class PrivacidadPantalla extends StatelessWidget {
  const PrivacidadPantalla({super.key});

  static const Color verde = Color(0xFF21452C);
  static const Color fondo = Color(0xFFF8F8F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        title: const Text('Privacidad y datos personales'),
        backgroundColor: verde,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.privacy_tip_outlined,
              size: 45,
              color: verde,
            ),
            const SizedBox(height: 16),

            const Text(
              'Tu privacidad importa',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            const Text(
              'En Apoyo Personal buscamos proteger tu información '
              'y utilizarla únicamente para ofrecer las funciones '
              'de la aplicación.',
              style: TextStyle(fontSize: 15, height: 1.5),
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.orange.shade300),
              ),
              child: const Text(
                'BORRADOR: este aviso está pendiente de revisión '
                'y aprobación por la persona responsable del '
                'tratamiento de los datos personales. No constituye '
                'todavía el aviso definitivo.',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 24),

            _seccion(
              '1. Responsable de los datos personales',
              'Responsable: [NOMBRE COMPLETO DE LA PERSONA RESPONSABLE].\n\n'
              'Domicilio: [DOMICILIO DEL RESPONSABLE].\n\n'
              'Correo de contacto: [CORREO PARA PRIVACIDAD].\n\n'
              'La persona responsable será quien atienda las solicitudes '
              'relacionadas con el tratamiento de datos personales.',
            ),

            _seccion(
              '2. Información que podemos recopilar',
              'Dependiendo de las funciones que utilices, la aplicación '
              'puede tratar los siguientes datos:\n\n'
              '• Datos de cuenta: correo electrónico e identificador '
              'único de usuario administrados mediante Firebase Authentication.\n\n'
              '• Datos de perfil: alias o nombre anónimo elegido por '
              'la persona usuaria.\n\n'
              '• Datos de comunidad: texto de publicaciones, alias, '
              'identificador del autor y fecha de publicación.\n\n'
              '• Reportes: identificador de la publicación, identificador '
              'de quien reporta, motivo y estado de revisión.\n\n'
              '• Datos de objetivos personales: objetivos y seguimientos '
              'que se guardan localmente en el dispositivo.\n\n'
              'La aplicación no almacena directamente las contraseñas; '
              'la autenticación es gestionada por Firebase Authentication.',
            ),

            _seccion(
              '3. Información sensible',
              'Los objetivos y seguimientos personales pueden revelar '
              'información relacionada con hábitos de consumo o situaciones '
              'personales. Por ello, deben tratarse con especial cuidado.\n\n'
              'Te recomendamos no incluir información que permita '
              'identificarte a ti o a otras personas en las publicaciones '
              'de la comunidad.',
            ),

            _seccion(
              '4. Finalidades del tratamiento',
              'La información se utiliza para:\n\n'
              '• Permitir el registro y acceso a una cuenta.\n'
              '• Mantener el alias del perfil anónimo.\n'
              '• Guardar y mostrar publicaciones de la comunidad.\n'
              '• Recibir y revisar reportes de publicaciones.\n'
              '• Administrar la moderación de la comunidad.\n'
              '• Permitir la eliminación de cuentas y datos relacionados.\n'
              '• Mantener las funciones de la aplicación.',
            ),

            _seccion(
              '5. Almacenamiento de la información',
              'Los datos de autenticación y la información de la comunidad '
              'se gestionan mediante servicios de Firebase.\n\n'
              'Los objetivos y seguimientos personales se guardan '
              'localmente en el dispositivo mediante almacenamiento seguro '
              'del sistema. Estos datos no se sincronizan actualmente '
              'con Firestore.\n\n'
              'Las publicaciones aprobadas pueden ser visibles para otras '
              'personas usuarias de la comunidad. El identificador interno '
              'del autor no se muestra como parte del alias público.',
            ),

            _seccion(
              '6. Proveedores de servicios',
              'La aplicación utiliza servicios de Firebase, proporcionados '
              'por Google, para la autenticación y el almacenamiento de '
              'información de la comunidad.\n\n'
              'Estos proveedores pueden tratar información necesaria para '
              'prestar sus servicios conforme a sus propias condiciones '
              'y políticas de privacidad. La configuración y las '
              'condiciones aplicables deberán ser revisadas por la '
              'persona responsable.',
            ),

            _seccion(
              '7. Comunidad y moderación',
              'Las publicaciones aprobadas pueden ser consultadas por '
              'otras personas usuarias.\n\n'
              'Los reportes se utilizan para revisar contenido que pueda '
              'incumplir las reglas de la comunidad. El acceso a las '
              'funciones de administración está restringido a cuentas '
              'autorizadas.\n\n'
              'Evita compartir nombres completos, domicilios, teléfonos '
              'u otros datos personales en las publicaciones.',
            ),

            _seccion(
              '8. Personas menores de edad',
              'La aplicación no solicita ni verifica actualmente la edad '
              'de las personas usuarias.\n\n'
              'Debido a que puede tratar información personal y sensible, '
              'su uso por personas menores de edad requiere especial '
              'protección y revisión de las medidas correspondientes '
              'por parte de la persona responsable y, cuando corresponda, '
              'de sus representantes legales.',
            ),

            _seccion(
              '9. Conservación y eliminación',
              'Los objetivos y seguimientos locales permanecen en el '
              'dispositivo hasta que se eliminen desde la aplicación '
              'o se borren sus datos locales.\n\n'
              'Cuando se elimina una cuenta, la aplicación ejecuta '
              'un proceso para eliminar la cuenta de autenticación '
              'y los documentos relacionados que administra.\n\n'
              'La eliminación desde la aplicación no permite asegurar '
              'por sí sola la desaparición inmediata de posibles '
              'registros técnicos o respaldos sujetos a las políticas '
              'del proveedor.',
            ),

            _seccion(
              '10. Derechos sobre tus datos personales',
              'Puedes solicitar información sobre tus datos personales '
              'y, cuando corresponda, ejercer los derechos de acceso, '
              'rectificación, cancelación u oposición (ARCO).\n\n'
              'Para realizar una solicitud, utiliza el siguiente medio:\n\n'
              'Correo: [CORREO PARA SOLICITUDES DE PRIVACIDAD].\n\n'
              'La persona responsable deberá revisar y atender las '
              'solicitudes conforme a la legislación aplicable.',
            ),

            _seccion(
              '11. Seguridad',
              'Se utilizan mecanismos de autenticación y almacenamiento '
              'seguro para proteger determinadas funciones e información. '
              'Sin embargo, ningún sistema puede garantizar seguridad '
              'absoluta frente a todos los riesgos.',
            ),

            _seccion(
              '12. Cambios al aviso de privacidad',
              'Este aviso puede actualizarse cuando cambien las funciones '
              'de la aplicación, los datos tratados o las finalidades '
              'del tratamiento.\n\n'
              'La versión vigente deberá estar disponible dentro de '
              'la aplicación e indicar su fecha de actualización.',
            ),

            const SizedBox(height: 24),

            const Divider(),

            const Text(
              'Fecha de última actualización: [FECHA].',
              style: TextStyle(
                fontSize: 13,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Apoyo Personal',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: verde,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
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