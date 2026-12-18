import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

const navy = Color(0xFF101C35);
const blue = Color(0xFF2F6BFF);
const pale = Color(0xFFF3F6FC);

void main() => runApp(const KreaNovaApp());

class KreaNovaApp extends StatelessWidget {
  const KreaNovaApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'KreaNova Digital Studio',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: blue, primary: blue),
          scaffoldBackgroundColor: Colors.white,
          fontFamily: 'Roboto',
        ),
        home: const StudioHome(),
      );
}

class StudioHome extends StatefulWidget {
  const StudioHome({super.key});

  @override
  State<StudioHome> createState() => _StudioHomeState();
}

class _StudioHomeState extends State<StudioHome> {
  int selected = 0;
  final pages = const [HomePage(), ServicesPage(), ProjectsPage(), ContactPage()];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          titleSpacing: 20,
          title: const Row(children: [
            Icon(Icons.auto_awesome, color: blue),
            SizedBox(width: 8),
            Text('KreaNova', style: TextStyle(fontWeight: FontWeight.w800, color: navy)),
          ]),
          actions: [
            IconButton(
              tooltip: 'Nous contacter sur WhatsApp',
              onPressed: openWhatsApp,
              icon: const Icon(Icons.chat_bubble_outline, color: blue),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: IndexedStack(index: selected, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selected,
          onDestinationSelected: (index) => setState(() => selected = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Accueil'),
            NavigationDestination(icon: Icon(Icons.grid_view_outlined), selectedIcon: Icon(Icons.grid_view), label: 'Services'),
            NavigationDestination(icon: Icon(Icons.work_outline), selectedIcon: Icon(Icons.work), label: 'Projets'),
            NavigationDestination(icon: Icon(Icons.mail_outline), selectedIcon: Icon(Icons.mail), label: 'Contact'),
          ],
        ),
      );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(28)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('KreaNova Digital Studio  ·  Pointe-Noire', style: TextStyle(color: Color(0xFFB8C9FF), fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(height: 18),
              RichText(text: const TextSpan(style: TextStyle(fontSize: 34, height: 1.12, fontWeight: FontWeight.w800, color: Colors.white), children: [
                TextSpan(text: 'Donnons vie à vos\n'),
                TextSpan(text: 'idées numériques.', style: TextStyle(color: Color(0xFF91B0FF))),
              ])),
              const SizedBox(height: 14),
              const Text('Sites web, identités visuelles, vidéos et outils bureautiques : un seul studio pour rendre votre activité visible et plus simple à gérer.', style: TextStyle(color: Color(0xFFE0E7F5), height: 1.5)),
              const SizedBox(height: 20),
              FilledButton.icon(onPressed: openWhatsApp, icon: const Icon(Icons.chat), label: const Text('Demander un devis')),
              const SizedBox(height: 18),
              ClipRRect(borderRadius: BorderRadius.circular(18), child: SvgPicture.asset('assets/images/hero-web.svg', height: 150, width: double.infinity, fit: BoxFit.cover)),
            ]),
          ),
          const SizedBox(height: 26),
          const SectionHeading('Un studio proche de vos réalités', 'Des solutions numériques claires, pensées pour vos objectifs.'),
          const SizedBox(height: 14),
          const InfoCard(icon: Icons.track_changes, title: 'Notre mission', text: 'Rendre les services numériques accessibles et utiles aux entreprises et porteurs de projets.'),
          const InfoCard(icon: Icons.handshake_outlined, title: 'Notre engagement', text: 'Un périmètre et un prix clairs, le respect des délais et un accompagnement simple.'),
          const SizedBox(height: 18),
          const SectionHeading('Nos domaines', 'Quatre pôles, un seul interlocuteur.'),
          const SizedBox(height: 14),
          const Wrap(spacing: 8, runSpacing: 8, children: [DomainChip(icon: Icons.language, label: 'Web'), DomainChip(icon: Icons.palette_outlined, label: 'Design'), DomainChip(icon: Icons.movie_outlined, label: 'Motion'), DomainChip(icon: Icons.insert_chart_outlined, label: 'Office')]),
        ],
      );
}

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});
  static const services = [
    ('KreaNova Web', 'Sites vitrines, WordPress, applications web et outils de gestion.', Icons.language, 'Sites et applications'),
    ('KreaNova Design', 'Logos, chartes graphiques, affiches, flyers et visuels sociaux.', Icons.palette_outlined, 'Logos et supports'),
    ('KreaNova Motion', 'Montage vidéo, publicités courtes et contenus promotionnels.', Icons.movie_outlined, 'Vidéos promotionnelles'),
    ('KreaNova Office', 'Tableaux Excel, tableaux de bord, présentations et automatisation.', Icons.insert_chart_outlined, 'Excel et présentations'),
  ];
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
        const SectionHeading('Nos services', 'Choisissez un service ou combinez plusieurs expertises.'),
        const SizedBox(height: 16),
        for (final item in services) Card(color: pale, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [CircleAvatar(backgroundColor: Colors.white, foregroundColor: blue, child: Icon(item.$3)), const SizedBox(width: 12), Expanded(child: Text(item.$1, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: navy)))]),
          const SizedBox(height: 12), Text(item.$2, style: const TextStyle(height: 1.5)),
          const SizedBox(height: 12), Text(item.$4, style: const TextStyle(color: blue, fontWeight: FontWeight.w700)),
          Align(alignment: Alignment.centerRight, child: TextButton.icon(onPressed: openWhatsApp, icon: const Icon(Icons.arrow_forward), label: const Text('Demander un devis'))),
        ]))),
      ]);
}

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});
  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  String filter = 'Tous';
  static const projects = [
    ('Site vitrine pour un hôtel', 'Présentation des chambres et services avec demande de réservation.', 'assets/images/realisation-hotel.webp', 'Web'),
    ('Gestion de stock et facturation', 'Produits, alertes de stock faible et préparation des factures.', 'assets/images/realisation-cricroc.webp', 'Web'),
    ('Boutique en ligne', 'Catalogue, recherche de produits et panier pour un commerce local.', 'assets/images/realisation-boutique.webp', 'Web'),
    ('Tableau de bord commercial', 'Indicateurs clés et graphiques de suivi des ventes mensuelles.', 'assets/images/demo-tableau-excel.svg', 'Office'),
    ('Identité visuelle Mboka Café', 'Logo, emballage et supports imprimés pour une marque de café.', 'assets/images/realisation-design-mboka.webp', 'Design'),
    ('Identité visuelle Solaé', 'Identité de marque et packaging pour des soins botaniques.', 'assets/images/realisation-design-solae.webp', 'Design'),
  ];
  @override
  Widget build(BuildContext context) {
    final visible = projects.where((project) => filter == 'Tous' || project.$4 == filter).toList();
    return ListView(padding: const EdgeInsets.all(20), children: [
      const SectionHeading('Nos réalisations', 'Quelques projets de démonstration de notre savoir-faire.'),
      const SizedBox(height: 14),
      Wrap(spacing: 8, children: ['Tous', 'Web', 'Design', 'Office'].map((value) => ChoiceChip(label: Text(value), selected: filter == value, onSelected: (_) => setState(() => filter = value)).build(context)).toList()),
      const SizedBox(height: 12),
      for (final project in visible) Card(clipBehavior: Clip.antiAlias, elevation: 0, color: pale, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (project.$3.endsWith('.svg'))
          SvgPicture.asset(project.$3, height: 180, width: double.infinity, fit: BoxFit.cover)
        else
          Image.asset(project.$3, height: 180, width: double.infinity, fit: BoxFit.cover),
        Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(project.$1, style: const TextStyle(fontWeight: FontWeight.w800, color: navy, fontSize: 17)),
          const SizedBox(height: 6), Text(project.$2, style: const TextStyle(height: 1.4)),
          const SizedBox(height: 8), const Text('Projet de démonstration', style: TextStyle(color: blue, fontWeight: FontWeight.w600)),
        ])),
      ])),
    ]);
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
        const SectionHeading('Parlons de votre projet', 'Expliquez-nous votre besoin, nous vous répondrons rapidement.'),
        const SizedBox(height: 18),
        const InfoCard(icon: Icons.location_on_outlined, title: 'Pointe-Noire', text: 'République du Congo'),
        const InfoCard(icon: Icons.phone_outlined, title: '+242 06 628 46 80', text: 'Téléphone et WhatsApp'),
        const InfoCard(icon: Icons.email_outlined, title: 'kreanova12@gmail.com', text: 'E-mail professionnel'),
        const SizedBox(height: 16),
        FilledButton.icon(onPressed: openWhatsApp, icon: const Icon(Icons.chat), label: const Text('Écrire sur WhatsApp')),
        const SizedBox(height: 10),
        OutlinedButton.icon(onPressed: openEmail, icon: const Icon(Icons.mail_outline), label: const Text('Envoyer un e-mail')),
        const SizedBox(height: 28),
        const SectionHeading('Repères tarifaires', 'Tarifs de départ, à confirmer selon le périmètre du projet.'),
        const SizedBox(height: 12),
        const InfoCard(icon: Icons.palette_outlined, title: 'Logo', text: 'À partir de 15 000 FCFA'),
        const InfoCard(icon: Icons.movie_outlined, title: 'Vidéo promotionnelle', text: 'À partir de 45 000 FCFA'),
        const InfoCard(icon: Icons.language, title: 'Site vitrine', text: 'À partir de 90 000 FCFA'),
      ]);
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, this.subtitle, {super.key});
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: navy)),
        const SizedBox(height: 6), Text(subtitle, style: const TextStyle(color: Color(0xFF5D6677), height: 1.45)),
      ]);
}

class InfoCard extends StatelessWidget {
  const InfoCard({required this.icon, required this.title, required this.text, super.key});
  final IconData icon;
  final String title;
  final String text;
  @override
  Widget build(BuildContext context) => Card(color: pale, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)), child: Padding(padding: const EdgeInsets.all(16), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: blue), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(color: navy, fontWeight: FontWeight.w700)), const SizedBox(height: 4), Text(text, style: const TextStyle(color: Color(0xFF5D6677), height: 1.4))])),
      ])));
}

class DomainChip extends StatelessWidget {
  const DomainChip({required this.icon, required this.label, super.key});
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Chip(avatar: Icon(icon, size: 18, color: blue), label: Text(label), backgroundColor: pale, side: BorderSide.none, padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6));
}

Future<void> openWhatsApp() async {
  final uri = Uri.parse('https://wa.me/242066284680?text=${Uri.encodeComponent('Bonjour KreaNova, je souhaite discuter d’un projet.')}');
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

Future<void> openEmail() async {
  final uri = Uri(scheme: 'mailto', path: 'kreanova12@gmail.com', queryParameters: {'subject': 'Demande de projet - KreaNova'});
  await launchUrl(uri);
}
