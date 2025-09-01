//import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Inscription extends StatefulWidget {
  const Inscription({super.key});

  @override
  State<Inscription> createState() => _InscriptionState();
}

class _InscriptionState extends State<Inscription> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void inscription() async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Inscription réussie, hourra hourra hourra🎉!")),
      );
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Oups! $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Page d'Inscription")),
      body: Column(
        children: [
          Center(
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.all(100),
              children: [
                TextField(
                  controller: emailController,
                  textAlign: TextAlign.start,
                  decoration: InputDecoration(labelText: "Email"),
                ),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(labelText : "Password..."),
                ),

                SizedBox(height: 20),

                ElevatedButton(
                  onPressed: inscription,
                  child: Text("S'inscrire"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
