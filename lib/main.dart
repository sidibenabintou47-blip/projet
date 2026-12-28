import 'package:flutter/material.dart';

import 'pages/accueil_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const CampusConnectApp());
}

class CampusConnectApp extends StatelessWidget {
  const CampusConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CampusConnect',

      // Notre thème personnalisé
      theme: AppTheme.theme,

      // Ouverture directe sur l'accueil
      home: const AccueilPage(),
    );
  }
}