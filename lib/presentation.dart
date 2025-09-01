import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'declaration.dart';
import 'inscription.dart';

final String nomApp = "Fail0verflow";
final String description =
    "Une application intuitive de gestion de tâches, conçue pour organiser efficacement vos activités personnelles et professionnelles au quotidien, avec une interface moderne, claire et dynamique.";
final String verify = "Possède déjà un compte?";
final String connecter = "Se connecter";

class Presentation extends StatefulWidget {
  const Presentation({super.key});

  @override
  State<Presentation> createState() => _PresentationState();
}

class _PresentationState extends State<Presentation> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Scaffold(
        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          children: [
            Text(nomApp, style: titreB),
            SizedBox(height: 10),
            Text(description, style: textM),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) => const Inscription(),
                  ),
                );
              },
              child: Text("Demarrer Ici", style: textM),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  label: Icon(FontAwesome.google),
                ),
                SizedBox(width: 10),
                ElevatedButton.icon(
                  //A voir après
                  onPressed: () {},
                  label: Icon(FontAwesome.apple),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(verify, style: textM),
                SizedBox(width: 5),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) => const Inscription(),
                      ),
                    );
                  },
                  child: Text(connecter, style: textM),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
