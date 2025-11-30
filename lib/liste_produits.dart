import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'produit.dart'; // your Produit model
import 'produitItem.dart'; // your widget to display a product

class ProduitList extends StatelessWidget {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  ProduitList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des Produits'),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: firestore.collection('produits').snapshots(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Une erreur est survenue'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Map Firestore documents to Produit objects
          final List<Produit> produits = snapshot.data!.docs
              .map((doc) => Produit.fromFirestore(doc))
              .toList();

          if (produits.isEmpty) {
            return const Center(child: Text('Aucun produit trouvé'));
          }

          return ListView.builder(
            itemCount: produits.length,
            itemBuilder: (context, index) => ProduitItem(produit: produits[index]),
          );
        },
      ),
    );
  }
}
