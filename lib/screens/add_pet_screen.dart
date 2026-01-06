import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddPetScreen extends StatefulWidget {
  const AddPetScreen({super.key});

  @override
  State<AddPetScreen> createState() => _AddPetScreenState();
}

class _AddPetScreenState extends State<AddPetScreen> {
  final nameCtrl = TextEditingController();
  final ageCtrl = TextEditingController();
  final breedCtrl = TextEditingController();
  final locationCtrl = TextEditingController();

  File? image;

  Future pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => image = File(picked.path));
    }
  }

  Future uploadPet() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final ref = FirebaseStorage.instance
        .ref()
        .child("pets/${DateTime.now()}.jpg");

    await ref.putFile(image!);
    final imageUrl = await ref.getDownloadURL();

    await FirebaseFirestore.instance.collection('pets').add({
      'name': nameCtrl.text,
      'age': ageCtrl.text,
      'breed': breedCtrl.text,
      'location': locationCtrl.text,
      'imageUrl': imageUrl,
      'ownerId': uid,
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload Pet")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Pet Name")),
            TextField(controller: ageCtrl, decoration: const InputDecoration(labelText: "Age")),
            TextField(controller: breedCtrl, decoration: const InputDecoration(labelText: "Breed")),
            TextField(controller: locationCtrl, decoration: const InputDecoration(labelText: "Location")),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: pickImage, child: const Text("Pick Image")),
            ElevatedButton(
              onPressed: image == null ? null : uploadPet,
              child: const Text("Upload"),
            )
          ],
        ),
      ),
    );
  }
}
