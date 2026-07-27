import 'package:flutter/material.dart';

class FoodLevelBar extends StatelessWidget {
  final double value; // 0.0 - 1.0

  const FoodLevelBar({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    final percentage = (value * 100).toStringAsFixed(0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Food Level', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 14,
            backgroundColor: Colors.teal.shade100,
            valueColor: AlwaysStoppedAnimation(Colors.teal),
          ),
        ),
        const SizedBox(height: 6),
        Text('$percentage% remaining', style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
