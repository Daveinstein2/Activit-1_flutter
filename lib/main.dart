import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

/// ===============================
/// Widget principal de l'application
/// ===============================
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false,
      home: const PageAccueil(),
    );
  }
}

/// ===============================
/// Page d'accueil
/// ===============================
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),

      body: Center(
        child: Image.asset('assets/images/Magazine.jpeg', fit: BoxFit.cover),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pinkAccent,
        onPressed: () {
          debugPrint('Tu as cliqué dessus');
        },
        child: const Text('Click'),
      ),
    );
  }
}
