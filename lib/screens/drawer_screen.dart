import 'package:flutter/material.dart';
import 'package:module_nine_assignment/screens/home_screen.dart';
import 'add_edit_contact_screen.dart';
import 'favorites_screen.dart';
import 'settings_screen.dart';


class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: Column(
        children: [

          // DrawerHeader
            UserAccountsDrawerHeader(
              currentAccountPicture: const Icon(Icons.groups, size: 40, color: Colors.white),
              accountName: const Text('My Contacts', style: TextStyle(fontSize: 18)),
              accountEmail: const Text('Manage your friends easily'),
              decoration: const BoxDecoration(color: Color(0xFF4CAF50)),
           
          ),

          // Drawer Items
          _buildDrawerItem(
            icon: Icons.people,
            label: 'My Contacts',
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
            },
          ),
          _buildDrawerItem(
            icon: Icons.star,
            label: 'Favorites',
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const FavoritesScreen()));
            },
          ),
          _buildDrawerItem(
            icon: Icons.person_add_alt_sharp,
            label: 'Add Contact',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AddEditContactScreen()));
            },
          ),
          const Divider(),
          _buildDrawerItem(icon: Icons.info_outline, label: 'About App', onTap: () {}),
          _buildDrawerItem(
            icon: Icons.settings_outlined,
            label: 'Settings',
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
            },
          ),
          _buildDrawerItem(icon: Icons.logout_outlined, label: 'Logout', onTap: () {}),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({required IconData icon, required String label, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[700]),
      title: Text(label,style: TextStyle(fontWeight: .bold),),
      onTap: onTap,
    );
  }
}