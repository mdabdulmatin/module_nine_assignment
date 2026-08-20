import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart' as lottie;
import 'package:module_nine_assignment/screens/widgets/contact_tile.dart';
import '../models/contact_model.dart';
import '../database/contact_database.dart';
import 'add_edit_contact_screen.dart';
import 'drawer_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Contact> _contacts = [];
  bool _isSearching = false;
  List<Contact> _searchResults = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadContacts();
    _searchController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadContacts() async {
    final contacts = await DBHelper.getAllContacts();
    setState(() {
      _contacts = contacts;
    });
  }

  Future<void> _onSearchChanged(String query) async {
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
      });
      return;
    }
    final results = await DBHelper.searchContacts(query);
    setState(() {
      _searchResults = results;
    });
  }

  void _stopSearching() {
    setState(() {
      _isSearching = false;
      _searchController.clear();
      _searchResults.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final displayList = _isSearching && _searchController.text.isNotEmpty
        ? _searchResults
        : _contacts;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        leading: _isSearching
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _stopSearching,
              )
            : null,
        titleSpacing: _isSearching ? 0 : NavigationToolbar.kMiddleSpacing,
        title: _isSearching ? _buildSearchField() : const Text('My Contacts'),
        actions: [
          if (!_isSearching)
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                setState(() {
                  _isSearching = true;
                });
              },
            ),
          if (!_isSearching)
            IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
          if (_isSearching) const SizedBox(width: 16),
        ],
      ),
      drawer: const AppDrawer(),
      body: _contacts.isEmpty && !_isSearching
          ? _buildEmptyState()
          : Column(
              children: [
                if (!_isSearching)
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: TextField(
                      readOnly: true,
                      onTap: () => setState(() => _isSearching = true),
                      decoration: InputDecoration(
                        hintText: 'Search contacts...',
                        // right side search icon
                        suffixIcon: const Icon(
                          Icons.search,
                          size: 20,
                          color: Colors.grey,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        /// fixing dark theme
                       // fillColor: Colors.grey.shade200,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 10,
                        ),
                      ),
                    ),
                  ),
                Expanded(
                  child: displayList.isEmpty && _isSearching
                      ? const Center(child: Text('No contact found'))
                      : ListView.builder(
                          itemCount: displayList.length,
                          itemBuilder: (context, index) {
                            return ContactTile(
                              contact: displayList[index],
                              onDataChanged: () {
                                _loadContacts();
                                if (_isSearching) {
                                  _onSearchChanged(_searchController.text);
                                }
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditContactScreen()),
          );
          _loadContacts();
        },
        backgroundColor: const Color(0xFF4CAF50),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        textAlign: .start,
        textAlignVertical: .center,
        controller: _searchController,
        autofocus: true,
        onChanged: _onSearchChanged,
        style: const TextStyle(color: Colors.black, fontSize: 16),
        decoration: InputDecoration(
          isDense: true,
          hintText: 'Search...',
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey, size: 20),
                  onPressed: () {
                    _searchController.clear();
                    _onSearchChanged('');
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 200,
            width: 200,
            child: lottie.Lottie.asset('assets/noresult.json'),
          ),
          const SizedBox(height: 20),
          const Text(
            'No contacts yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Add your first contact by tapping the + button below',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
