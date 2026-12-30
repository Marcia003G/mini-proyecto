import 'package:flutter/material.dart';

import '../../about/screens/about_screen.dart';
import '../../skills/screens/skills_screen.dart';
import '../../contact/screens/contact_screen.dart';

enum _Section {
  about,
  skills,
  contact,
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // La aplicación inicia mostrando la sección Sobre mí.
  _Section _currentSection = _Section.about;

  // Cambia el título de acuerdo con la sección seleccionada.
  String get _sectionTitle {
    switch (_currentSection) {
      case _Section.about:
        return 'Sobre mí';
      case _Section.skills:
        return 'Habilidades';
      case _Section.contact:
        return 'Contacto';
    }
  }

  // Muestra el contenido correspondiente a cada sección.
  Widget _buildCurrentSection() {
    switch (_currentSection) {
      case _Section.about:
        return const AboutScreen();
      case _Section.skills:
        return const SkillsScreen();
      case _Section.contact:
        return const ContactScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_sectionTitle),
        actions: [
          PopupMenuButton<_Section>(
            tooltip: 'Seleccionar sección',
            icon: const Icon(Icons.more_vert),
            onSelected: (section) {
              setState(() {
                _currentSection = section;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: _Section.about,
                child: Text('Sobre mí'),
              ),
              PopupMenuItem(
                value: _Section.skills,
                child: Text('Habilidades'),
              ),
              PopupMenuItem(
                value: _Section.contact,
                child: Text('Contacto'),
              ),
            ],
          ),
        ],
      ),
      body: _buildCurrentSection(),
    );
  }
}