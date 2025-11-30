import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart' as ui_auth;
import 'liste_produits.dart'; // Make sure to import your ListProduits widget

class LoginEcran extends StatelessWidget {
  const LoginEcran({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Utilisateur connecté
        if (snapshot.hasData && snapshot.data != null) {
          return ProduitList(); // Show the products list
        }
        // Utilisateur non connecté
        return ui_auth.SignInScreen(
          providers: [
            ui_auth.EmailAuthProvider(),
          ],
        );
      },
    );
  }
}
