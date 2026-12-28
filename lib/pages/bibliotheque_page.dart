import 'package:flutter/material.dart';

class BibliothequePage extends StatelessWidget {
  const BibliothequePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bibliothèque numérique'),
      ),
      body: const Center(
        child: Text('Bienvenue dans la bibliothèque'),
      ),
    );
  }
}