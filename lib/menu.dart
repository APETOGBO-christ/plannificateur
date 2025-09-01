import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
//import 'package:plannificateur/main.dart';
import 'declaration.dart';
//import 'package:image_picker/image_picker.dart';
//import 'dart:io';
import 'templates.dart';
import 'analytics.dart';
import 'settings.dart';
import 'categorie.dart';

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key, required this.nom, required this.prenom});
  final String nom, prenom;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      subtitle: Text(nom, style: stitreR),
      title: Text(prenom, style: stitreR),
    );
  }
}

class SideBAr extends StatefulWidget {
  const SideBAr({super.key});

  @override
  State<SideBAr> createState() => _SideBArState();
}

class _SideBArState extends State<SideBAr> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color.fromARGB(255, 12, 28, 77),
        child: Padding(
          padding: EdgeInsets.only(top: 30, left: 15, bottom: 30, right: 50),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(radius: 100, child: Icon(Icons.person)),
              Wrap(
                children: [ProfileMenu(nom: "MITCHELL", prenom: "Joy")],
              ),

              TextField(
                decoration: InputDecoration(
                  hintText: "Templates",
                  hintStyle: textNB,
                  prefixIcon: Icon(
                    Icons.bookmark_outline_sharp,
                    color: addButtonBlues,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                ),

                readOnly: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Template()),
                  );
                },
              ),

              TextField(
                decoration: InputDecoration(
                  hintText: "Categories",
                  hintStyle: textNB,
                  prefixIcon: Icon(Icons.grid_view, color: addButtonBlues),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                ),
                readOnly: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Categorie()),
                  );
                },
              ),

              TextField(
                decoration: InputDecoration(
                  hintText: "Analytics",
                  hintStyle: textNB,
                  prefixIcon: Icon(
                    FontAwesome.pie_chart,
                    color: addButtonBlues,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                ),
                readOnly: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Analytics()),
                  );
                },
              ),

              TextField(
                decoration: InputDecoration(
                  hintText: "Settings",
                  hintStyle: textNB,
                  prefixIcon: Icon(
                    Icons.settings_outlined,
                    color: addButtonBlues,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                ),
                readOnly: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Settings()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
