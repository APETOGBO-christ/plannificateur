//import 'package:flutter/material.dart';
// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class ImagePickers extends StatefulWidget {
  const ImagePickers({super.key});

  @override
  State<ImagePickers> createState() => _ImagePickersState();
}

class _ImagePickersState extends State<ImagePickers> {
  File? image;
  Future<void> requestPermission() async {
    if (Platform.isAndroid) {
      if (await isAndroid13OrAbove()) {
        await Permission.photos.request();
        await Permission.videos.request();
        await Permission.audio.request();
      } else {
        await Permission.storage.request();
      }
    } else {
      await Permission.photos.request();
    }
  }

  Future<bool> isAndroid13OrAbove() async {
    try {
      final version = int.parse(Platform.version.split(".")[0]);
      return version >= 33;
    } catch (_) {
      return false;
    }
  }

  Future<void> pickImage() async {
    await requestPermission();
    final picker = ImagePicker();
    final result = await picker.pickImage(source: ImageSource.gallery);

    if (result != null) {
      print("Chemin de l'image : ${result.path}");
      setState(() {
        image = File(result.path);
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Image non sélectionné")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircleAvatar(
          radius: 100,
          backgroundImage: image != null ? FileImage(image!) : null,
          child: image == null ? Icon(Icons.person_2_outlined, size: 80) : null,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: pickImage,
        child: TextButton(onPressed: () {}, child: Text("Profil Image")),
      ),
    );
  }
}
