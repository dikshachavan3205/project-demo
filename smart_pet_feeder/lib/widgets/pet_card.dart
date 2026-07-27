import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PetCard extends StatelessWidget {
  final DateTime lastFed;
  const PetCard({super.key, required this.lastFed});

  @override
  Widget build(BuildContext context) {
    final last = DateFormat('hh:mm a').format(lastFed);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Image.asset('assets/pet.png', height: 80, width: 80),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Buddy', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 6),
              Text('Last fed: $last', style: const TextStyle(color: Colors.grey)),
            ]),
          ],
        ),
      ),
    );
  }
}
