// ignore_for_file: unused_element, must_be_immutable

import 'package:flutter/material.dart';
//import 'package:firebase_core/firebase_core.dart';
import 'declaration.dart';
import 'taskcreation.dart';
import 'menu.dart';
import 'connexion.dart';
import 'inscription.dart';
import 'settings.dart';

final String nom = "Joy";
final int taskNumber = 20;
int nbtask = 0;
List<String> taskOfUser = [];

class StuffSearchDelegate extends SearchDelegate {
  @override
  Widget buildResults(BuildContext context) {
    List<String> resultat = taskOfUser.where((produit) {
      return produit.toLowerCase().contains(query.toLowerCase());
    }).toList();

    if (resultat.isEmpty) {
      return Center(child: Text("La liste est vide"));
    }

    return ListView.builder(
      itemCount: resultat.length,
      itemBuilder: (context, index) => ListTile(title: Text(resultat[index])),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    List<String> suggestions = taskOfUser.where((suggestion) {
      return suggestion.toLowerCase().contains(query.toLowerCase());
    }).toList();

    if (suggestions.isEmpty) {
      return Center(child: Text("Aucun Résultat"));
    }

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(suggestions[index]),
          onTap: () {
            return showResults(context);
          },
        );
      },
    );
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: Icon(Icons.arrow_back),
    );
  }

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
        },
        icon: Icon(Icons.clear),
      ),
    ];
  }
}

class TaskCard extends StatelessWidget {
  final int totalTask;
  final int completedTask;
  final String taskname;
  final dynamic colorsApplied;

  const TaskCard({
    super.key,
    required this.taskname,
    required this.colorsApplied,
    required this.totalTask,
    required this.completedTask,
  });

  @override
  Widget build(BuildContext context) {
    double progressBar = completedTask / totalTask;

    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      width: 170,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Text(
                "$totalTask tasks",
                style: textR,
                textAlign: TextAlign.start,
              ),
              SizedBox(height: 7),
              Text(taskname, style: stitreR),
              SizedBox(height: 7),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progressBar,
                  backgroundColor: bgPink,
                  valueColor: AlwaysStoppedAnimation<Color>(colorsApplied),
                  minHeight: 2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/*void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const TodoList());
}*/
void main() {
  runApp(const TodoList());
}

class TodoList extends StatelessWidget {
  const TodoList({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen(), debugShowCheckedModeBanner: false);
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String querytask = "";
  void createTask() {
    setState(() {
      nbtask = nbtask + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SideBAr()),
            );
          },
          icon: Icon(Icons.menu),
          color: Colors.black87,
          padding: EdgeInsets.symmetric(horizontal: 20),
        ),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(context: context, delegate: StuffSearchDelegate());
            },
            icon: Icon(Icons.search),
            color: Colors.black87,
          ),
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => Settings() ));

            },
            icon: Icon(Icons.settings),
            color: Colors.black87,
          ),
          SizedBox(width: 20),
        ],
      ),

      //body
      body: Padding(
        padding: EdgeInsets.only(left: 27, top: 10, bottom: 20, right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text("What's Up, $nom!", style: titreB),
            SizedBox(height: 25),
            Text("CATEGORIES", style: textR),
            SizedBox(height: 13),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TaskCard(
                    taskname: 'Business',
                    colorsApplied: taskDotPink,
                    totalTask: 100,
                    completedTask: 60,
                  ),

                  TaskCard(
                    taskname: 'Masterclass',
                    colorsApplied: taskDotBlue,
                    totalTask: 20,
                    completedTask: 13,
                  ),

                  TaskCard(
                    taskname: 'Meeting',
                    colorsApplied: taskDotGreen,
                    totalTask: 110,
                    completedTask: 70,
                  ),

                  TaskCard(
                    taskname: 'Travel',
                    colorsApplied: taskDotYellow,
                    totalTask: 60,
                    completedTask: 25,
                  ),

                  TaskCard(
                    taskname: 'Learning',
                    colorsApplied: taskDotRed,
                    totalTask: 35,
                    completedTask: 12,
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),

            Text("TODAY'S TASKS", style: textR),
            SizedBox(height: 13),
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: nbtask,
                itemBuilder: (context, index) {
                  return Container(
                    width: MediaQuery.of(context).size.width * 0.95,
                    margin: EdgeInsets.only(
                      top: 0,
                      right: 20,
                      bottom: 4,
                      left: 0,
                    ),
                    padding: EdgeInsets.only(
                      top: 10,
                      right: 0,
                      bottom: 10,
                      left: 7,
                    ),
                    color: Colors.white,

                    child: Row(
                      children: [
                        SizedBox(height: 15),
                        SizedBox(width: 5),
                        Icon(Icons.circle_outlined, color: taskDotPink),
                        SizedBox(width: 12),
                        Text(taskOfUser[index], style: textM),
                        SizedBox(height: 15),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final String? results = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Taskcreation(querytask: ""),
            ),
          );
          if (results != null && results.isNotEmpty) {
            setState(() {
              taskOfUser.add(results);
              nbtask = taskOfUser.length;
            });
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
