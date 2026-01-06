import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ContactOwnerScreen extends StatelessWidget {
  final String ownerId;
  const ContactOwnerScreen({super.key, required this.ownerId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Owner Details")),
      body: FutureBuilder(
        future: FirebaseFirestore.instance.collection('users').doc(ownerId).get(),
        builder: (_, snapshot) {
          if (!snapshot.hasData) return const CircularProgressIndicator();
          final data = snapshot.data!;
          return Column(
            children: [
              Text("Name: ${data['name']}"),
              Text("Email: ${data['email']}"),
              Text("Phone: ${data['phone']}"),
            ],
          );
        },
      ),
    );
  }
}
