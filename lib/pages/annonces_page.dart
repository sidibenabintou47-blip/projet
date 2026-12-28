import 'package:flutter/material.dart';

class AnnoncesPage extends StatelessWidget {
  const AnnoncesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Annonces universitaires'),
      ),
      body: const Center(
        child: Text('Les annonces de votre établissement'),
      ),
    );
  }
}