import 'package:flutter/material.dart';

import '../../core/widgets/section_header.dart';
import '../../core/widgets/info_tile.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // Encabezado de la sección
              const SectionHeader(
                icon: Icons.person_outline,
                title: 'Sobre mí',
              ),

              const SizedBox(height: 25),

              // Fotografía o representación del perfil
              CircleAvatar(
                radius: 55,
                backgroundColor:
                    Theme.of(context).colorScheme.primaryContainer,
                child: Icon(
                  Icons.person,
                  size: 65,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),

              const SizedBox(height: 15),

              // Nombre
              Text(
                'Marcia Guerrero',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),

              const SizedBox(height: 8),

              Text(
                'Estudiante de Desarrollo de Software',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),

              const SizedBox(height: 25),

              // Información académica
              const SectionHeader(
                icon: Icons.school_outlined,
                title: 'Información académica',
              ),

              const SizedBox(height: 12),

              const InfoTile(
                icon: Icons.computer,
                title: 'Carrera',
                subtitle: 'Desarrollo de Software',
              ),

              const InfoTile(
                icon: Icons.menu_book_outlined,
                title: 'Nivel académico',
                subtitle: '5to semestre',
              ),

              const SizedBox(height: 20),

              // Presentación personal
              const SectionHeader(
                icon: Icons.description_outlined,
                title: 'Presentación',
              ),

              const SizedBox(height: 12),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Text(
                    'Estudiante interesado en el desarrollo de '
                    'aplicaciones, programación y nuevas tecnologías.',
                    textAlign: TextAlign.justify,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
