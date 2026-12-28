import 'package:flutter/material.dart';

import '../widgets/service_card.dart';
import 'bibliotheque_page.dart';
import 'moyennes_page.dart';
import 'annonces_page.dart';
import 'emploi_du_temps_page.dart';
import 'devoirs_page.dart';

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // En-tête
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              color: const Color(0xFF203D80),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'CampusConnect',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(
                        Icons.notifications_none,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Bonjour, étudiant(e) !',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Rappel
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFE8CD),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.warning_amber,
                                color: Colors.orange,
                                size: 20,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Consultez vos prochaines échéances.',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 14),

                        const Text(
                          'Mes Services Étudiants',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Grille des cinq fonctionnalités
                        GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics:
                              const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 1.65,
                          children: const [
                            ServiceCard(
                              titre: 'Bibliothèque',
                              description: 'Cours, TD et examens',
                              icone: Icons.menu_book,
                              couleur: Color(0xFFDCEAFF),
                              page: BibliothequePage(),
                            ),
                            ServiceCard(
                              titre: 'Mes Moyennes',
                              description: 'Notes et coefficients',
                              icone: Icons.calculate,
                              couleur: Color(0xFFD7F5ED),
                              page: MoyennesPage(),
                            ),
                            ServiceCard(
                              titre: 'Annonces',
                              description: 'Informations officielles',
                              icone: Icons.campaign,
                              couleur: Color(0xFFFFE8C9),
                              page: AnnoncesPage(),
                            ),
                            ServiceCard(
                              titre: 'Emploi du temps',
                              description: 'Planning des cours',
                              icone: Icons.calendar_month,
                              couleur: Color(0xFFEBDDFA),
                              page: EmploiDuTempsPage(),
                            ),
                            ServiceCard(
                              titre: 'Mes Devoirs',
                              description: 'Travaux et échéances',
                              icone: Icons.assignment,
                              couleur: Color(0xFFFFDDE4),
                              page: DevoirsPage(),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        const Text(
                          'Actualités du campus',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Card(
                          color: Colors.white,
                          child: ListTile(
                            leading: Icon(
                              Icons.event,
                              color: Color(0xFF203D80),
                            ),
                            title: Text(
                              'Bienvenue sur CampusConnect',
                              style: TextStyle(fontSize: 13),
                            ),
                            subtitle: Text(
                              'Vos informations universitaires ici.',
                              style: TextStyle(fontSize: 11),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // Navigation inférieure
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            label: 'Moyennes',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Planning',
          ),
        ],
        onDestinationSelected: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const MoyennesPage(),
              ),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const EmploiDuTempsPage(),
              ),
            );
          }
        },
      ),
    );
  }
}