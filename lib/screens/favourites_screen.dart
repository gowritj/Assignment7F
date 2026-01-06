import 'package:flutter/material.dart';
import 'package:module/favourites_provider.dart';
import 'package:provider/provider.dart';


class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favs = Provider.of<FavoritesProvider>(context).favorites;

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: ListView.builder(
        itemCount: favs.length,
        itemBuilder: (_, i) => ListTile(
          title: Text(favs[i].name),
          subtitle: Text(favs[i].breed),
        ),
      ),
    );
  }
}
