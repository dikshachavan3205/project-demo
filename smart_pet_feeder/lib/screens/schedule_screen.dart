import 'package:flutter/material.dart';
import 'dart:async';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  List<String> feedingTimes = ["08:00 AM", "01:00 PM", "07:00 PM"];

  Future<void> addSchedule() async {
    TimeOfDay? newTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (newTime != null) {
      String formattedTime = newTime.format(context);
      setState(() {
        feedingTimes.add(formattedTime);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("⏰ Feeding time set for $formattedTime"),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void removeSchedule(String time) {
    setState(() {
      feedingTimes.remove(time);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("❌ Removed $time from schedule"),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text(
          "Feeding Schedule 🕒",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: feedingTimes.isEmpty
            ? const Center(
                child: Text(
                  "No schedules yet.\nTap + to add feeding time!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: feedingTimes.length,
                itemBuilder: (context, index) {
                  final time = feedingTimes[index];
                  return Card(
                    color: Colors.teal.shade50,
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.schedule, color: Colors.teal),
                      title: Text(
                        time,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () => removeSchedule(time),
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addSchedule,
        icon: const Icon(Icons.add),
        label: const Text("Add Schedule"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
    );
  }
}
