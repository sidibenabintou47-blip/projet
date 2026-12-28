import 'package:flutter/material.dart';

class MoyennesPage extends StatelessWidget {
  const MoyennesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes moyennes'),
      ),
      body: const Center(
        child: Text('Calcul des moyennes'),
      ),
    );
  }
}