import 'package:flutter/material.dart';
import 'dart:async'; // for timer
import '../notifications/notification_service.dart'; // ✅ import notifications

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double foodLevel = 0.6; // 60% full
  String nextFeeding = "6:00 PM";
  bool isFeeding = false;

  // 🐾 Simulate feeding process with notifications
  void feedPet() async {
    if (isFeeding) return; // prevent double click

    setState(() {
      isFeeding = true;
    });

    // 🔔 Notification: Feeding started
    NotificationService.showNotification(
      title: "🍖 Feeding Time!",
      body: "Feeding your pet has started.",
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("🍖 Feeding your pet..."),
        behavior: SnackBarBehavior.floating,
      ),
    );

    // Simulate feeding duration (3 seconds)
    Timer(const Duration(seconds: 3), () {
      setState(() {
        foodLevel = (foodLevel - 0.1).clamp(0.0, 1.0);
        isFeeding = false;
        nextFeeding = "Tomorrow 8:00 AM";
      });

      // 🔔 Notification: Feeding completed
      NotificationService.showNotification(
        title: "🐾 Feeding Completed!",
        body: "Your pet is happy and well-fed ❤️",
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("🐾 Feeding done! Your pet is happy ❤️"),
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text(
          "Smart Pet Feeder 🐾",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🐕 Pet Bowl Image
            Expanded(
              child: Center(
                child: Image.asset(
                  'assets/pet.png',
                  height: 200,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // 📊 Food Level Indicator
            const SizedBox(height: 10),
            Text(
              "Food Level",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.teal.shade700,
              ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: foodLevel,
              minHeight: 12,
              borderRadius: BorderRadius.circular(20),
              backgroundColor: Colors.teal.shade100,
              valueColor: const AlwaysStoppedAnimation(Colors.teal),
            ),
            const SizedBox(height: 6),
            Text(
              "${(foodLevel * 100).toStringAsFixed(0)}% full",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 24),

            // 🕓 Next Feeding Info
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.schedule, color: Colors.teal),
                const SizedBox(width: 6),
                Text(
                  "Next Feeding: $nextFeeding",
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // 🍗 Feed Now Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              ),
              onPressed: () async {
              feedPet(); // for animation + notification
              await EspService.feedNow(); // send REST call to ESP32  
              },
              icon: isFeeding
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.pets, size: 24),
              label: Text(
                isFeeding ? "Feeding..." : "Feed Now",
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
