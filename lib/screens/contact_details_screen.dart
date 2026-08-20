import 'package:flutter/material.dart';
import '../database/contact_database.dart';
import '../models/contact_model.dart';
import 'add_edit_contact_screen.dart';

class ContactDetailsScreen extends StatefulWidget {
  final Contact contact;

  const ContactDetailsScreen({super.key, required this.contact});

  @override
  State<ContactDetailsScreen> createState() => _ContactDetailsScreenState();
}

class _ContactDetailsScreenState extends State<ContactDetailsScreen> {
  late Contact _currentContact;
  bool _isUpdated = false;

  @override
  void initState() {
    super.initState();
    _currentContact = widget.contact;
  }

  Color _getAvatarColor(String name) {
    if (name.trim().isEmpty) return Colors.grey;
    final List<Color> colors = [
      const Color(0xFF7E57C2),
      const Color(0xFF4DB6AC),
      const Color(0xFFFF8A80),
      const Color(0xFFFFB74D),
      const Color(0xFF64B5F6),
    ];
    int asciiValue = name.trim().toUpperCase().codeUnitAt(0);
    return colors[asciiValue % colors.length];
  }

  Future<void> _navigateToEditScreen() async {
    final updatedContact = await Navigator.push<Contact>(
      context,
      MaterialPageRoute(
        builder: (_) => AddEditContactScreen(contact: _currentContact),
      ),
    );

    if (!mounted) return;

    if (updatedContact != null) {
      setState(() {
        _currentContact = updatedContact;
        _isUpdated = true;
      });
    }
  }

  Future<void> _showDeleteDialog() async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
           /// fixing dark theme problem
          //  backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.delete,
                    color: Color(0xFFE53935),
                    size: 28,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Delete Contact',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                     /// fixing dark theme problem
                    //   color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style:  TextStyle(
                      fontSize: 14,
                       /// fixing dark theme problem
                        color: Theme.of(context).textTheme.bodyMedium!.color,
                      height: 1.5,
                    ),
                    children: [
                      const TextSpan(text: 'Are you sure you want to delete\n',),
                      // Need to bold the text--;
                      TextSpan(
                        text: '${_currentContact.name}?',
                        style:  TextStyle(fontWeight: FontWeight.bold, color:  Theme.of(context).textTheme.bodyMedium!.color),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context, false),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: BorderSide(color: Colors.grey.shade400),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),

                          /// fixing dark theme problem
                          //    foregroundColor: Colors.black87,
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context, true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF44336),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Delete',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (confirm == true && mounted) {
      if (_currentContact.id != null) {
        await DBHelper.deleteContact(_currentContact.id!);
        if (mounted) {
          Navigator.pop(context, true);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        Navigator.pop(context, _isUpdated);
      },

      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context, _isUpdated),
          ),
          title: const Text(
            'Contact Details',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: _navigateToEditScreen,
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: _showDeleteDialog,
            ),
          ],
        ),

        body: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              CircleAvatar(
                radius: 45,
                backgroundColor: _getAvatarColor(_currentContact.name),
                child: Text(
                  _currentContact.initials,
                  style: const TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _currentContact.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  decoration: BoxDecoration(
                    /// fixing dark theme problem
                    // color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildInfoRow(
                          icon: Icons.phone,
                          title: _currentContact.phone,
                          subtitle: 'Mobile',
                        ),
                        if (_currentContact.email.isNotEmpty)
                          _buildInfoRow(
                            icon: Icons.email,
                            title: _currentContact.email,
                            subtitle: 'Email',
                          ),
                        if (_currentContact.address.isNotEmpty)
                          _buildInfoRow(
                            icon: Icons.location_on,
                            title: _currentContact.address,
                            subtitle: 'Address',
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // widget; displaying the contact
  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 24),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:  TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,

                    /// fixing dark theme problem
                     color: Theme.of(context).textTheme.bodyMedium!.color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,

                    /// fixing dark theme problem
                     color: Theme.of(context).textTheme.bodyMedium!.color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
