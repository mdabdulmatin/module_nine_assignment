import 'package:flutter/material.dart';
import 'package:module_nine_assignment/database/contact_database.dart';
import 'package:module_nine_assignment/models/contact_model.dart';
import 'package:module_nine_assignment/screens/widgets/contact_tile.dart';
import 'drawer_screen.dart';
import 'add_edit_contact_screen.dart';
import 'search_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Contact> _favoriteContacts = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await DBHelper.getFavoriteContacts();
    if (mounted) {
      setState(() {
        _favoriteContacts = favorites;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchScreen()),
              );
            },
          ),


          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),


      drawer: const AppDrawer(),
      body: _favoriteContacts.isEmpty
          ? const Center(child: Text('No favorite contacts yet', style: TextStyle(fontSize: 20),))
          : ListView.builder(
        itemCount: _favoriteContacts.length,
        itemBuilder: (context, index) {
          return ContactTile(
            contact: _favoriteContacts[index],
            isFavoritePage: true,
            onDataChanged: _loadFavorites,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // isFavorite true; so that the contact is saved directly as a favorite.
          await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AddEditContactScreen(isFavoriteDefault: true),
              )
          );
          _loadFavorites();
        },
        backgroundColor: const Color(0xFF4CAF50),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}




