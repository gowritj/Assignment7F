import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:module/favourites_provider.dart';
import 'package:module/pet_model.dart';
import 'package:module/screens/add_pet_screen.dart';
import 'package:module/screens/contact_owner_screen.dart';
import 'package:module/screens/favourites_screen.dart';
import 'package:module/screens/profile_screen.dart';
import 'package:provider/provider.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pets for Adoption"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FavoritesScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen())),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddPetScreen())),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('pets').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final pets = snapshot.data!.docs.map((doc) {
            return Pet.fromMap(doc.id, doc.data() as Map<String, dynamic>);
          }).toList();

          return ListView.builder(
            itemCount: pets.length,
            itemBuilder: (context, i) {
              final pet = pets[i];
              final favProvider = Provider.of<FavoritesProvider>(context);

              return Card(
                child: ListTile(
                  leading: Image.network(pet.imageUrl, width: 60, fit: BoxFit.cover),
                  title: Text(pet.name),
                  subtitle: Text("${pet.breed} • Age: ${pet.age}"),
                  trailing: IconButton(
                    icon: Icon(
                      favProvider.isFavorite(pet.id) ? Icons.favorite : Icons.favorite_border,
                    ),
                    onPressed: () => favProvider.toggleFavorite(pet),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ContactOwnerScreen(ownerId: pet.ownerId)),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
