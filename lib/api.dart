import 'dart:convert';
import 'package:http/http.dart' as http;

// URL de l'API
const String apiUrl = 'https://dummyjson.com/products?limit=20';

// Fonction pour récupérer les produits
Future<List<dynamic>> chargerProduits() async {
  final response = await http.get(Uri.parse(apiUrl));

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);

    return data['products'];
  } else {
    throw Exception('Erreur lors du chargement des produits');
  }
}
