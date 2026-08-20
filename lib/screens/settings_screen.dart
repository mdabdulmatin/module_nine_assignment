import 'package:flutter/material.dart';
import '../main.dart'; //
import 'drawer_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      drawer: const AppDrawer(),
      body: ListView(
        children: [
          const SizedBox(height: 10),

          _buildSettingsItem(
              icon: Icons.palette_outlined,
              label: 'Theme',
              value: isDark ? 'Dark' : 'Light'
          ),
          _buildSettingsItem(
            icon: Icons.brightness_6_outlined,
            label: 'Change Theme',
            value: 'Light / Dark',
            trailing: Switch(
              value: isDark,
              onChanged: (value) {

                MyApp.of(context).toggleTheme();
              },
              activeThumbColor: const Color(0xFF4CAF50),
            ),
          ),
          _buildSettingsItem(icon: Icons.info_outline, label: 'About App', isArrow: true),
          _buildSettingsItem(icon: Icons.update_outlined, label: 'Version', value: '1.0.0'),
        ],
      ),
    );
  }

// widget
  Widget _buildSettingsItem({
    required IconData icon,
    required String label,
    String value = '',
    Widget? trailing,
    bool isArrow = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF4CAF50)),
      title: Text(label),
      subtitle: (trailing == null && value.isNotEmpty)
          ? Text(value, style: const TextStyle(fontSize: 12))
          : null,
      trailing: trailing ?? (isArrow ? const Icon(Icons.chevron_right, color: Colors.grey) : null),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    );
  }
}

