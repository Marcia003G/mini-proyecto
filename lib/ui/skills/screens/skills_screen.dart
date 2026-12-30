import 'package:flutter/material.dart';

import '../../core/widgets/section_header.dart';
import '../../core/widgets/info_tile.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Encabezado de la sección
              const SectionHeader(
                icon: Icons.psychology_outlined,
                title: 'Mis habilidades',
              ),

              const SizedBox(height: 20),

              // Introducción
              Text(
                'Estas son algunas de las habilidades y '
                'conocimientos que he desarrollado durante '
                'mi formación académica.',
                textAlign: TextAlign.justify,
                style: Theme.of(context).textTheme.bodyLarge,
              ),

              const SizedBox(height: 20),

              // Habilidad 1
              const InfoTile(
                icon: Icons.code,
                title: 'Programación',
                subtitle: 'Desarrollo de aplicaciones y lógica de programación.',
              ),

              // Habilidad 2
              const InfoTile(
                icon: Icons.storage,
                title: 'Bases de datos',
                subtitle: 'Diseño, consultas y administración de bases de datos.',
              ),

              // Habilidad 3
              const InfoTile(
                icon: Icons.web,
                title: 'Desarrollo web',
                subtitle: 'Conocimientos de HTML, CSS, PHP y Bootstrap.',
              ),

              // Habilidad 4
              const InfoTile(
                icon: Icons.devices,
                title: 'Desarrollo móvil',
                subtitle: 'Creación de interfaces y aplicaciones con Flutter.',
              ),

              // Habilidad 5
              const InfoTile(
                icon: Icons.groups_outlined,
                title: 'Trabajo en equipo',
                subtitle: 'Colaboración y comunicación en proyectos académicos.',
              ),

            ],
          ),
        ),
      ),
    );
  }
}