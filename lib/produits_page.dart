
import 'package:flutter/material.dart';

import 'api.dart';
import 'produit_page.dart';
import 'main.dart';

class ProduitsPage extends StatefulWidget {
  const ProduitsPage({super.key});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  late Future<List<dynamic>> futureProduits;

  String categorieSelectionnee = 'Tous';

  @override
  void initState() {
    super.initState();
    futureProduits = chargerProduits();
  }

  Future<void> actualiser() async {
    setState(() {
      futureProduits = chargerProduits();
    });
    await futureProduits;
  }

  void ouvrirProduit(dynamic produit) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProduitPage(
          titre: produit['title'],
          prix: (produit['price'] as num).toDouble(),
          image: produit['thumbnail'],
          stock: produit['stock'] ?? 1,
        ),
      ),
    );
  }

  Widget carteProduit(dynamic produit) {
    return Card(
      color: AppColors.white,
      elevation: 2,
      shadowColor: AppColors.navy.withValues(alpha: 0.10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => ouvrirProduit(produit),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 125,
              width: double.infinity,
              color: AppColors.softGray,
              padding: const EdgeInsets.all(10),
              child: Image.network(
                produit['thumbnail'],
                fit: BoxFit.contain,
                webHtmlElementStrategy:
                    WebHtmlElementStrategy.fallback,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.image_not_supported_outlined,
                    size: 32,
                    color: Colors.grey,
                  );
                },
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(11),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      produit['category']
                          .toString()
                          .replaceAll('-', ' '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      produit['title'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.navy,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '\$${(produit['price'] as num).toStringAsFixed(2)}',
                            maxLines: 1,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.orange,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 10,
                          color: AppColors.navy,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              width: 38,
              height: 38,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 10),
            const Text(
              'Nos Produits',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: futureProduits,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.orange,
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.wifi_off,
                    size: 40,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 15),
                  const Text('Impossible de charger les produits.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        futureProduits = chargerProduits();
                      });
                    },
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }

          final produits = snapshot.data ?? [];

          final categories = produits
              .map((p) => p['category'].toString())
              .toSet()
              .toList()
            ..sort();

          final toutesCategories = ['Tous', ...categories];

          final produitsFiltres = categorieSelectionnee == 'Tous'
              ? produits
              : produits
                  .where((p) =>
                      p['category'] == categorieSelectionnee)
                  .toList();

          return RefreshIndicator(
            color: AppColors.orange,
            onRefresh: actualiser,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 22, 18, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Découvrez nos produits',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            color: AppColors.navy,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${produitsFiltres.length} produits disponibles',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 52,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      scrollDirection: Axis.horizontal,
                      itemCount: toutesCategories.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final categorie = toutesCategories[index];
                        final selectionnee =
                            categorieSelectionnee == categorie;

                        return ChoiceChip(
                          label: Text(
                            categorie == 'Tous'
                                ? 'Tous'
                                : categorie.replaceAll('-', ' '),
                          ),
                          selected: selectionnee,
                          onSelected: (selected) {
                            setState(() {
                              categorieSelectionnee = categorie;
                            });
                          },
                          selectedColor: AppColors.navy,
                          backgroundColor: AppColors.softGray,
                          labelStyle: TextStyle(
                            color: selectionnee
                                ? AppColors.white
                                : AppColors.navy,
                            fontWeight: FontWeight.w600,
                          ),
                          side: BorderSide.none,
                          showCheckmark: false,
                        );
                      },
                    ),
                  ),
                ),
                if (produitsFiltres.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Text(
                        'Aucun produit dans cette catégorie.',
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          return carteProduit(produitsFiltres[index]);
                        },
                        childCount: produitsFiltres.length,
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 280,
                        mainAxisExtent: 310,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
