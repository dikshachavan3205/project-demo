import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  final VoidCallback onThemeToggle;

  const SettingsScreen({super.key, required this.onThemeToggle});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text(
          "Settings ⚙️",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🌓 Theme Toggle
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 3,
            child: SwitchListTile(
              title: const Text(
                "Dark Mode 🌙",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                isDark
                    ? "Switch to Light Mode ☀️"
                    : "Switch to Dark Mode 🌙",
                style: const TextStyle(fontSize: 14),
              ),
              secondary: const Icon(Icons.brightness_6, color: Colors.teal),
              value: isDark,
              onChanged: (_) {
                widget.onThemeToggle();
              },
            ),
          ),

          const SizedBox(height: 16),

          // 🔔 Notification Toggle
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 3,
            child: SwitchListTile(
              title: const Text(
                "Feeding Notifications 🔔",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                notificationsEnabled
                    ? "Notifications are ON"
                    : "Notifications are OFF",
              ),
              secondary: const Icon(Icons.notifications_active,
                  color: Colors.teal),
              value: notificationsEnabled,
              onChanged: (value) {
                setState(() {
                  notificationsEnabled = value;
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(value
                        ? "🐶 Notifications enabled!"
                        : "🔕 Notifications disabled!"),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // ℹ️ About App Card
          Card(
            color: Colors.teal.shade50,
            elevation: 2,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "About Smart Pet Feeder 🐾",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Smart Pet Feeder helps you automate and monitor your pet’s feeding schedule with ease! "
                    "Feed your furry friend on time, every time. ❤️",
                    style: TextStyle(fontSize: 15, height: 1.4),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
