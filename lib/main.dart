import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MiAppPersonalizada());
}

class MiAppPersonalizada extends StatelessWidget {
  const MiAppPersonalizada({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perfil de Jhandry',
      theme: ThemeData(
        // Propiedad 1: Uso de Material 3
        useMaterial3: true,
        // Propiedad 2: Esquema de colores personalizado
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        // Propiedad 3: Color de fondo del Scaffold
        scaffoldBackgroundColor: const Color(0xFF1A1A2E),
        // Propiedad 4: Tema de texto personalizado
        textTheme: const TextTheme(
          displaySmall: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          bodyLarge: TextStyle(
            fontSize: 18,
            color: Colors.white70,
          ),
        ),
      ),
      home: const PerfilScreen(),
    );
  }
}

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil Académico'),
        // Acciones con íconos funcionales
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              debugPrint('Configuración abierta');
            },
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              debugPrint('Búsqueda iniciada');
            },
          ),
        ],
        // BackgroundColor propio
        backgroundColor: Colors.indigo.withValues(alpha: 0.8),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          // Card con elevation y shape personalizados (RoundedRectangleBorder)
          Card(
            elevation: 15,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
              side: const BorderSide(color: Colors.indigoAccent, width: 1),
            ),
            color: Colors.indigo.withValues(alpha: 0.2),
            child: const Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Widget 1: Nombre completo con Icono (CENTRADO)
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.person, color: Colors.indigoAccent),
                        const SizedBox(width: 10),
                        Text(
                          'Jhandry Jaramillo',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Widget 2: Número de cédula con Icono
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.badge, color: Colors.indigoAccent),
                      SizedBox(width: 10),
                      Text(
                        'Cédula: 1105310989',
                        style: TextStyle(fontSize: 16, color: Colors.blueAccent),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  // Widget 3: Carrera con Icono
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.school, color: Colors.indigoAccent),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Carrera: Ingeniería en Tecnologías de la Información',
                          style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  // Widget Adicional: Correo Electrónico con Icono
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.email, color: Colors.indigoAccent),
                      SizedBox(width: 10),
                      Text(
                        'jhjaramillope@uide.edu.ec',
                        style: TextStyle(fontSize: 16, color: Colors.indigoAccent),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          // Widget 4: Foto de Perfil con estilo circular
          Center(
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.indigoAccent, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const CircleAvatar(
                radius: 80,
                // REEMPLAZA EL LINK DE ABAJO CON EL URL DE TU IMAGEN
                backgroundImage: NetworkImage(
                  'https://media.licdn.com/dms/image/v2/D4E03AQFEfwYjdFl8HQ/profile-displayphoto-shrink_800_800/B4EZczMaVdH8Ac-/0/1748910581592?e=1779926400&v=beta&t=dIIm8CRnvcB3w4-Cp7fYD7gXTBpuVWQDCpMJD9IDSmc',
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          // Widget 5: ElevatedButton con debugPrint()
          ElevatedButton.icon(
            onPressed: () async {
              debugPrint('Redirigiendo a WhatsApp...');
              final Uri whatsappUri = Uri.parse('https://wa.me/593990889372');
              if (!await launchUrl(whatsappUri, mode: LaunchMode.externalApplication)) {
                debugPrint('No se pudo abrir WhatsApp');
              }
            },
            icon: const Icon(Icons.chat),
            label: const Text('Contactar Ahora'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
              backgroundColor: Colors.indigoAccent,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
      // FloatingActionButton que muestra un SnackBar usando ScaffoldMessenger
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('¡Hola! Mensaje enviado con exito.'),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              backgroundColor: Colors.indigoAccent,
              action: SnackBarAction(
                label: 'Cerrar',
                textColor: Colors.white,
                onPressed: () {},
              ),
            ),
          );
        },
        backgroundColor: Colors.indigoAccent,
        child: const Icon(Icons.message, color: Colors.white),
      ),
    );
  }
}
