import 'package:flutter/material.dart';
import 'produit.dart';
class ProduitItem extends StatelessWidget {

  final  Produit produit; // Replace 'dynamic' with your actual Produit type

  const ProduitItem({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      trailing: Text('${produit.marque} £'),
      title: Text(produit.designation),
      subtitle: Text('Marque: ${produit.marque}\nCatégorie: ${produit.categorie}\nPrix: \$${produit.prix}\nQuantité: ${produit.quantite}'),
    );
  }
}