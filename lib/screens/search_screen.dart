import 'package:flutter/material.dart';
import 'package:module_nine_assignment/database/contact_database.dart';
import 'package:module_nine_assignment/models/contact_model.dart';
import 'package:module_nine_assignment/screens/widgets/contact_tile.dart';


class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  List<Contact> _searchResults = [];

  void _onSearchChanged() async {
    final results = await DBHelper.searchContacts(_searchController.text);
    setState(() {
      _searchResults = results;
    });
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        title: Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: TextField(
            controller: _searchController,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Search contacts...',
              hintStyle: TextStyle(color: Colors.white60),
              border: InputBorder.none,
            ),
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
      body: _searchResults.isEmpty && _searchController.text.isNotEmpty
          ? const Center(child: Text('No contact found'))
          : ListView.separated(
              itemCount: _searchResults.length,
              separatorBuilder: (ctx, idx) => const Divider(height: 1, indent: 70),
              itemBuilder: (context, index) {
                return ContactTile(
                  contact: _searchResults[index],
                  onDataChanged: _onSearchChanged, 
                );
              },
            ),
    );
  }
}