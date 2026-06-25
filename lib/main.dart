import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recettes Gourmandes',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Contrôleur pour gérer le défilement automatique avec les flèches
  final ScrollController _scrollController = ScrollController();

  // Liste enrichie avec toutes tes recettes et les bonnes extensions d'images
  List<Map<String, dynamic>> recettes = <Map<String, dynamic>>[
    {
      "nom": "Thieboudienne",
      "image": "assets/images/thieboudienne.jpg",
      "description": "Le plat national sénégalais : riz au poisson rouge ou blanc, accompagné de légumes frais (chou, carotte, manioc...).",
      "prix": 2500,
    },
    {
      "nom": "Yassa au Poulet",
      "image": "assets/images/yassa_poulet.jpg",
      "description": "Poulet mariné et grillé, servi avec une généreuse sauce aux oignons caramélisés, moutarde et citron.",
      "prix": 3000,
    },
    {
      "nom": "Mafé au Bœuf",
      "image": "assets/images/mafe_bœuf.jpg",
      "description": "Un ragoût onctueux de viande de bœuf mijoté dans une sauce savoureuse à base de pâte d'arachide.",
      "prix": 2500,
    },
    {
      "nom": "Dibi d'Agneau",
      "image": "assets/images/dibi_agneau.jpg",
      "description": "Morceaux d'agneau assaisonnés et grillés au feu de bois, servis avec des oignons et de la moutarde.",
      "prix": 5000,
    },
    {
      "nom": "Pastels au Poisson",
      "image": "assets/images/pastels_poisson.jpg",
      "description": "Beignets croustillants farcis au poisson épicé, accompagnés d'une sauce tomate piquante fait maison.",
      "prix": 1500,
    },
    {
      "nom": "Burger Spécial",
      "image": "assets/images/burger.jpg",
      "description": "Burger savoureux accompagné de frites croustillantes, légumes frais et un steak juteux.",
      "prix": 3500,
    },
    {
      "nom": "Salade César",
      "image": "assets/images/salade.jpg",
      "description": "Salade fraîche composée de poulet grillé, de croûtons dorés et d'une vinaigrette maison.",
      "prix": 2000,
    },
    {
      "nom": "Pizza Royale",
      "image": "assets/images/pizza.jpg",
      "description": "Une délicieuse pizza garnie de fromage fondant, de champignons frais et de tomates juteuses.",
      "prix": 5000,
    },
  ];

  // Liste de recettes bonus mise à jour avec tes images spécifiées
  final List<Map<String, dynamic>> _recettesBonus = [
    {
      "nom": "Chawarma Poulet",
      "image": "assets/images/chawarma_poulet.jpg",
      "description": "Sandwich oriental au poulet émincé et sauce ail.",
      "prix": 2000
    },
    {
      "nom": "Fataya Viande",
      "image": "assets/images/fataya_viande.jpg",
      "description": "Chaussons frits farcis à la viande hachée bien épicée.",
      "prix": 1200
    },
    {
      "nom": "Jus de Bissap",
      "image": "assets/images/jus_bissap.jpg",
      "description": "Boisson rafraîchissante à base de fleurs d'hibiscus et de menthe.",
      "prix": 500
    },
    {
      "nom": "Jus de Bouye",
      "image": "assets/images/default.jpg", // Conservé par défaut si pas d'image spécifique
      "description": "Jus local onctueux préparé à base de pain de singe (fruit du baobab).",
      "prix": 700
    },
  ];
  int _bonusIndex = 0;

  // Fonction pour scroller proprement vers le haut ou vers le bas
  void _scroller(bool versLeBas) {
    if (_scrollController.hasClients) {
      final double positionCible = versLeBas
          ? _scrollController.position.maxScrollExtent
          : _scrollController.position.minScrollExtent;

      _scrollController.animateTo(
        positionCible,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  // Ajout automatique d'une recette au clic sur le bouton "+"
  void _ajouterRecetteAutomatique() {
    setState(() {
      // Sélectionne une recette bonus cycliquement
      final nouvelleRecette = _recettesBonus[_bonusIndex % _recettesBonus.length];
      recettes.add({
        "nom": "${nouvelleRecette['nom']} #${(recettes.length + 1)}",
        "image": nouvelleRecette['image'],
        "description": nouvelleRecette['description'],
        "prix": nouvelleRecette['prix'],
      });
      _bonusIndex++;
    });

    // Petit message de confirmation en bas de l'écran
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Nouvelle recette ajoutée : ${recettes.last['nom']} ! 🎉"),
        duration: const Duration(seconds: 1),
      ),
    );

    // Scroll automatique vers le bas pour voir la nouvelle recette ajoutée
    Future.delayed(const Duration(milliseconds: 300), () => _scroller(true));
  }

  void _supprimerRecette(int index) {
    setState(() {
      recettes.removeAt(index);
    });
  }

  void _modifierRecette(int index) {
    final nomController = TextEditingController(text: recettes[index]["nom"]);
    final prixController = TextEditingController(text: recettes[index]["prix"].toString());
    final descController = TextEditingController(text: recettes[index]["description"]);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Modifier la recette"),
          content: SizedBox(
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nomController,
                  decoration: const InputDecoration(labelText: "Nom"),
                ),
                TextField(
                  controller: prixController,
                  decoration: const InputDecoration(labelText: "Prix (FCFA)"),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: descController,
                  decoration: const InputDecoration(labelText: "Description"),
                  maxLines: 2,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Annuler"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  recettes[index]["nom"] = nomController.text;
                  recettes[index]["prix"] = int.tryParse(prixController.text) ?? recettes[index]["prix"];
                  recettes[index]["description"] = descController.text;
                });
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange),
              child: const Text("Enregistrer", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _voirDetails(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(
          nom: recettes[index]["nom"],
          image: recettes[index]["image"],
          description: recettes[index]["description"],
          prix: recettes[index]["prix"],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🍽️ Le Menu du Restaurant"),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_upward, size: 26),
            tooltip: "Scroller vers le haut",
            onPressed: () => _scroller(false),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_downward, size: 26),
            tooltip: "Scroller vers le bas",
            onPressed: () => _scroller(true),
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _ajouterRecetteAutomatique,
        backgroundColor: Colors.deepOrange,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFF9A9E), Color(0xFFFAD0C4)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 15),

            // --- SECTION : MENU DU JOUR ---
            if (recettes.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.amber[50],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.amber, width: 3),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4))
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: const BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16),
                            topRight: Radius.circular(16),
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            "⭐ MENU DU JOUR ⭐",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    recettes[0]["nom"],
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "${recettes[0]["prix"]} FCFA",
                                    style: const TextStyle(
                                      fontSize: 18,
                                      color: Colors.deepOrange,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    recettes[0]["description"],
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(color: Colors.grey[700], fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: () => _voirDetails(0),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepOrange,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                              ),
                              child: const Column(
                                children: [
                                  Icon(Icons.restaurant_menu, color: Colors.white),
                                  SizedBox(height: 4),
                                  Text("Voir", style: TextStyle(color: Colors.white, fontSize: 12)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],

            // Titre de la carte
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "📖 Notre Carte Complète",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [Shadow(color: Colors.black38, blurRadius: 4, offset: Offset(0, 2))],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // --- SECTION : LISTE DES RECETTES ---
            Expanded(
              child: recettes.isEmpty
                  ? const Center(
                child: Text(
                  "Plus aucune recette sur la carte ! ➕",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              )
                  : ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.only(bottom: 80),
                itemCount: recettes.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => _voirDetails(index),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.deepOrange,
                                      width: 2,
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      recettes[index]["image"],
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return const Icon(Icons.fastfood, size: 40, color: Colors.grey);
                                      },
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        recettes[index]["nom"],
                                        style: const TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        "${recettes[index]["prix"]} FCFA",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.deepOrange,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Divider(height: 1, color: Color(0xFFEEEEEE)),
                          Padding(
                            padding: const EdgeInsets.all(4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Expanded(
                                  child: TextButton.icon(
                                    onPressed: () => _voirDetails(index),
                                    icon: const Icon(Icons.visibility, size: 14),
                                    label: const Text("Voir", style: TextStyle(fontSize: 12)),
                                    style: TextButton.styleFrom(foregroundColor: Colors.teal),
                                  ),
                                ),
                                Expanded(
                                  child: TextButton.icon(
                                    onPressed: () => _modifierRecette(index),
                                    icon: const Icon(Icons.edit, size: 14),
                                    label: const Text("Modifier", style: TextStyle(fontSize: 12)),
                                    style: TextButton.styleFrom(foregroundColor: Colors.blue),
                                  ),
                                ),
                                Expanded(
                                  child: TextButton.icon(
                                    onPressed: () => _supprimerRecette(index),
                                    icon: const Icon(Icons.delete, size: 14),
                                    label: const Text("Supprimer", style: TextStyle(fontSize: 12)),
                                    style: TextButton.styleFrom(foregroundColor: Colors.red),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String nom;
  final String image;
  final String description;
  final int prix;

  const DetailPage({
    super.key,
    required this.nom,
    required this.image,
    required this.description,
    required this.prix,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(nom),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              image,
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.35,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: MediaQuery.of(context).size.height * 0.35,
                  color: Colors.grey[300],
                  child: const Icon(Icons.fastfood, size: 80, color: Colors.grey),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        nom,
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "$prix FCFA",
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.deepOrange),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Description & Ingrédients",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 18, height: 1.6),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("$nom ajouté aux favoris ! ❤️")),
                        );
                      },
                      icon: const Icon(Icons.favorite),
                      label: const Text("Ajouter aux favoris", style: TextStyle(fontSize: 18)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}