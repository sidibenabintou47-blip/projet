import 'package:flutter/material.dart';

class EmploiDuTempsPage extends StatelessWidget {
  const EmploiDuTempsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emploi du temps'),
      ),
      body: const Center(
        child: Text('Votre planning des cours'),
      ),
    );
  }
}