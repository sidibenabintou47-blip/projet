import 'package:flutter/material.dart';

class DevoirsPage extends StatelessWidget {
  const DevoirsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes devoirs'),
      ),
      body: const Center(
        child: Text('Gestion des devoirs et des échéances'),
      ),
    );
  }
}