import 'package:flutter/material.dart';

import '../../core/widgets/section_header.dart';
import '../../core/widgets/info_tile.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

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
                icon: Icons.contact_mail_outlined,
                title: 'Medios de contacto',
              ),

              const SizedBox(height: 20),

              // Texto introductorio
              Text(
                'Puedes encontrarme a través de los siguientes '
                'medios de contacto.',
                textAlign: TextAlign.justify,
                style: Theme.of(context).textTheme.bodyLarge,
              ),

              const SizedBox(height: 20),

              // Correo electrónico
              const InfoTile(
                icon: Icons.email_outlined,
                title: 'Correo electrónico',
                subtitle: 'marciguerrero@hotmail.com',
              ),

              // Teléfono
              const InfoTile(
                icon: Icons.phone_outlined,
                title: 'Teléfono',
                subtitle: '0969848025',
              ),

              // GitHub
              const InfoTile(
                icon: Icons.code,
                title: 'GitHub',
                subtitle: 'github.com/Marcia003G',
              ),

              const SizedBox(height: 25),

              // Mensaje final
              Center(
                child: Column(
                  children: [

                    Icon(
                      Icons.connect_without_contact,
                      size: 45,
                      color: Theme.of(context).colorScheme.primary,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      '¡Gracias por visitar mi portafolio!',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),

                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}