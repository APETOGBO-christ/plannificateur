// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'declaration.dart';
import 'circle.dart';

class Taskcreation extends StatefulWidget {
  const Taskcreation({super.key, required this.querytask});
  final String querytask;

  @override
  State<Taskcreation> createState() => _TaskcreationState();
}

class _TaskcreationState extends State<Taskcreation> {
  TextEditingController showDate = TextEditingController();
  late TextEditingController _taskController;
  @override
  void initState() {
    super.initState();
    _taskController = TextEditingController(text: widget.querytask);
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Container(),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: IconButton.outlined(
              style: ButtonStyle(
                iconColor: WidgetStateProperty.all(
                  const Color.fromARGB(255, 111, 94, 152),
                ),
                side: WidgetStateProperty.all(BorderSide(color: raduis)),
              ),

              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.close),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            
            SizedBox(height: MediaQuery.of(context).size.height * 0.03),
            Row(
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.all(20),
                  child: SizedBox(
                    width: 170,
                    child: TextField(
                      controller: showDate,
                      decoration: InputDecoration(
                        hintText: "TODAY",
                        hintStyle: stitreR,
                        border: InputBorder.none,
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: Icon(
                          Icons.calendar_today_outlined,
                          color: raduistxt,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: raduis),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                      readOnly: true,
                      onTap: () {
                        _selectedDate();
                      },
                    ),
                  ),
                ),

                SizedBox(width: 5),
                CircularTargetIcon(),
              ],
            ),

            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 40, vertical: 20),
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.7,
                child: TextField(
                  controller: _taskController,
                  decoration: InputDecoration(
                    hintText: "Enter the task",
                    hintStyle: stitreR,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(width: 1, color: accentBlue),
                    ),
                    enabledBorder: InputBorder.none,
                  ),
                ),
              ),
            ),

            SizedBox(height: MediaQuery.of(context).size.height * 0.03),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: 24),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.drive_folder_upload_outlined,
                    color: raduistxt,
                  ),
                ),
                SizedBox(width: 50),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.flag_outlined, color: raduistxt),
                ),
                SizedBox(width: 50),
                IconButton(
                  onPressed: () {},
                  icon: Icon(FontAwesome.moon_o, color: raduistxt),
                ),
              ],
            ),
          ],
        ),
      ),

      floatingActionButton: SizedBox(
        height: 60,
        width: 180,
        child: FloatingActionButton(
          onPressed: () {
            String nouvelleTache = _taskController.text;
            Navigator.pop(context, nouvelleTache);
          },
          backgroundColor: const Color.fromARGB(255, 0, 94, 255),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("New Task", style: textNB),
              SizedBox(width: 8),
              Icon(Icons.keyboard_arrow_up, size: 16, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectedDate() async {
    // ignore: no_leading_underscores_for_local_identifiers
    DateTime? _picker = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (_picker != null) {
      setState(() {
        showDate.text = _picker.toString().split(" ")[0];
      });
    }
  }
}
