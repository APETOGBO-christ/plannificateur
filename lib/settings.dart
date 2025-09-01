import 'package:flutter/material.dart';
import 'inscription.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  late TextEditingController nameController;
  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: "Grace Toyata");
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        color: Colors.redAccent,
        child: SizedBox(
          height: double.infinity,
          //padding: EdgeInsets.symmetric(vertical: 40),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 90),
                Stack(
                  alignment: Alignment.topCenter,
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(25),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 20,
                                horizontal: 40,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromARGB(
                                      255,
                                      7,
                                      12,
                                      183,
                                    ).withValues(alpha: 0.3),
                                    blurRadius: 6,
                                    offset: Offset(0, 10),
                                  ),
                                ],
                              ),

                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 40),
                                child: Column(
                                  children: [
                                    SizedBox(height: 25),
                                    TextField(
                                      //controller: nameController,
                                      decoration: InputDecoration(
                                        labelText: "Name",
                                        labelStyle: TextStyle(),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                      readOnly: true,
                                    ),

                                    SizedBox(height: 25),

                                    TextField(
                                      //controller: nameController,
                                      decoration: InputDecoration(
                                        labelText: "numéro de téléphone",
                                        labelStyle: TextStyle(),
                                        focusedBorder: OutlineInputBorder(
                                          //borderSide: BorderSide.none,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                      readOnly: true,
                                    ),

                                    SizedBox(height: 25),

                                    TextField(
                                      //controller: nameController,
                                      decoration: InputDecoration(
                                        labelText: "Adresse",
                                        labelStyle: TextStyle(),
                                        focusedBorder: OutlineInputBorder(
                                          //borderSide: BorderSide.none,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                      readOnly: true,
                                    ),

                                    SizedBox(height: 25),

                                    TextField(
                                      obscureText: true,
                                      //controller: nameController,
                                      decoration: InputDecoration(
                                        labelText: "Password ",
                                        prefixIcon: Icon(Icons.lock_outlined),
                                        labelStyle: TextStyle(),

                                        focusedBorder: OutlineInputBorder(
                                          //borderSide: BorderSide.none,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                      readOnly: true,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(height: 30),
                            Divider(height: 1, color: Colors.grey),
                            SizedBox(height: 10),
                            ListTile(
                              title: Text(
                                "Tableau de progression",
                                style: TextStyle(),
                              ),
                              trailing: Icon(Icons.chevron_right_outlined),
                              onTap: () {
                                ////////////////
                              },
                            ),
                            SizedBox(height: 10),
                            ListTile(
                              title: Text(
                                "Condition d'utilisation",
                                style: TextStyle(),
                              ),
                              trailing: Icon(Icons.chevron_right_outlined),
                            ),
                            SizedBox(height: 30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                  child: TextButton.icon(
                                    onPressed: () {},
                                    label: Row(
                                      children: [
                                        Text("Appeler"),
                                        SizedBox(width: 5),
                                        Icon(Icons.call),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: 30),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: const Color.fromARGB(
                                      255,
                                      156,
                                      151,
                                      193,
                                    ).withValues(alpha: 0.3),
                                  ),

                                  child: TextButton.icon(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Inscription(),
                                        ),
                                      );
                                    },
                                    label: Row(
                                      children: [
                                        Text("Deconnexion"),
                                        SizedBox(width: 5),
                                        Icon(
                                          Icons
                                              .keyboard_double_arrow_right_outlined,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      top: -50,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.redAccent, width: 5),
                        ),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage("assets/Image/tof.jpg"),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
