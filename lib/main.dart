import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

/// =======================================
/// Widget principal de l'application
/// =======================================
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Magazine',
      home: PageAccueil(),
    );
  }
}

/// =======================================
/// Page d'accueil
/// =======================================
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.pink,
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            Image(image: AssetImage('assets/images/magazine.jpeg')),
            PartieTitre(),
            PartieTexte(),
            PartieIcone(),
            PartieRubrique(),
          ],
        ),
      ),
    );
  }
}

/// =======================================
/// Partie Titre
/// =======================================
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'MAGAZINE NUMÉRIQUE',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text(
            'Actualités • Culture • Innovation',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

/// =======================================
/// Partie Texte
/// =======================================
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: const Text(
        'Magazine Infos est un magazine numérique moderne qui '
        'propose des contenus variés autour de l’actualité, '
        'de la culture, de la mode et de l’innovation. '
        'Il permet aux lecteurs de rester informés à tout moment.',
        style: TextStyle(fontSize: 16),
        textAlign: TextAlign.justify,
      ),
    );
  }
}

/// =======================================
/// Partie Icônes
/// =======================================
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          _IconeColonne(icon: Icons.phone, label: 'TEL'),
          _IconeColonne(icon: Icons.email, label: 'MAIL'),
          _IconeColonne(icon: Icons.share, label: 'PARTAGE'),
        ],
      ),
    );
  }
}

/// Widget réutilisable pour une icône + texte
class _IconeColonne extends StatelessWidget {
  final IconData icon;
  final String label;

  const _IconeColonne({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.pink),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.pink)),
      ],
    );
  }
}

/// =======================================
/// Partie Rubrique (Images)
/// =======================================
class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset('assets/images/presse.jpg', width: 150),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset('assets/images/design.jpg', width: 150),
          ),
        ],
      ),
    );
  }
}
