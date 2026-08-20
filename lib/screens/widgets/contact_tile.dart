import 'package:flutter/material.dart';
import 'package:module_nine_assignment/database/contact_database.dart';
import 'package:module_nine_assignment/models/contact_model.dart';
import 'package:module_nine_assignment/screens/contact_details_screen.dart';

class ContactTile extends StatelessWidget {
  final Contact contact;
  final bool isFavoritePage; 
  final VoidCallback onDataChanged;

  const ContactTile({
    super.key, 
    required this.contact, 
    this.isFavoritePage = false,
    required this.onDataChanged,
  });

  // Generate Avatar Color Dynamically
  Color _getAvatarColor(String name) {
    if (name.isEmpty) return Colors.grey;
    final List<Color> colors = [
      const Color(0xFF7E57C2), // Purple
      const Color(0xFF4DB6AC), // Teal / Green
      const Color(0xFFFF8A80), // Pink
      const Color(0xFFFFB74D), // Orange
      const Color(0xFF64B5F6), // Blue
    ];
    int asciiValue = name.toUpperCase().codeUnitAt(0);
    return colors[asciiValue % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 22,
        backgroundColor: _getAvatarColor(contact.name),
        child: Text(
          contact.initials,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
      title: Text(
        contact.name, 
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)
      ),

      // -------- My Contacts Card view text; contact details
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 2),
          if (contact.email.isNotEmpty) 
            Text(contact.email, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          Text(contact.phone, style: const TextStyle(fontSize: 13, color: Colors.grey,fontWeight: .bold)),
        ],
      ),
      trailing: isFavoritePage

          // Favorite contact icon
          ? IconButton(
              icon: Icon(
                contact.isFavorite == 1 ? Icons.star : Icons.star_outline,
                color: const Color(0xFFFFB300),
              ),
              onPressed: () async {
                contact.isFavorite = (contact.isFavorite == 1) ? 0 : 1;
                await DBHelper.updateContact(contact);
                onDataChanged();
              },
            )
          : const Icon(Icons.chevron_right, color: Colors.grey),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ContactDetailsScreen(contact: contact)),
        );
        if (result == true) {
          onDataChanged();
        }
      },
    );
  }
}