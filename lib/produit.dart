import 'package:cloud_firestore/cloud_firestore.dart';

class Produit {
  String id;
  String marque;
  String designation;
  String categorie;
  double prix;
  String photo;
  int quantite;

  Produit({
    required this.id,
    required this.marque,
    required this.designation,
    required this.categorie,
    required this.prix,
    required this.photo,
    required this.quantite,
  });

 factory Produit.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
  final data = doc.data()!;

  return Produit(
    id: doc.id,
    marque: data['marque'] ?? '',
    designation: data['designation'] ?? '',
    categorie: data['categorie'] ?? '',
    prix: (data['prix'] as num?)?.toDouble() ?? 0.0,
    photo: data['photo'] ?? '',
    quantite: (data['quantite'] as num?)?.toInt() ?? 0,
  );
}

}
