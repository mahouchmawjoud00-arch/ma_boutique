import 'package:flutter/material.dart';
import 'main.dart';

class ProduitPage extends StatefulWidget {
  final String titre;
  final double prix;
  final String image;
  final int stock;

  const ProduitPage({
    super.key,
    required this.titre,
    required this.prix,
    required this.image,
    required this.stock,
  });

  @override
  State<ProduitPage> createState() => _ProduitPageState();
}

class _ProduitPageState extends State<ProduitPage> {
  int quantite = 1;

  double get total => widget.prix * quantite;

  void augmenter() {
    if (quantite < widget.stock) {
      setState(() {
        quantite++;
      });
    }
  }

  void diminuer() {
    if (quantite > 1) {
      setState(() {
        quantite--;
      });
    }
  }

  void ajouterAuPanier() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$quantite × ${widget.titre} ajouté(s) au panier',
        ),
        backgroundColor: AppColors.navy,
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
              'Détail du produit',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                widget.image,
                height: 250,
                width: double.infinity,
                fit: BoxFit.contain,
                webHtmlElementStrategy:
                    WebHtmlElementStrategy.fallback,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 250,
                    child: Icon(Icons.image_not_supported, size: 60),
                  );
                },
              ),
            ),
            const SizedBox(height: 25),
            Text(
              widget.titre,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '\$${widget.prix.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: AppColors.orange,
              ),
            ),
            const SizedBox(height: 12),
            Text('Stock disponible : ${widget.stock}'),
            const SizedBox(height: 30),
            const Text(
              'Quantité',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.navy,
              ),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: diminuer,
                  icon: const Icon(Icons.remove_circle_outline),
                  color: AppColors.navy,
                ),
                Text(
                  '$quantite',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: augmenter,
                  icon: const Icon(Icons.add_circle_outline),
                  color: AppColors.orange,
                ),
              ],
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.softGray,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total :',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppColors.navy,
                    ),
                  ),
                  Text(
                    '\$${total.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.orange,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: widget.stock > 0 ? ajouterAuPanier : null,
              icon: const Icon(Icons.shopping_cart),
              label: const Text('Ajouter au panier'),
            ),
          ],
        ),
      ),
    );
  }
}
