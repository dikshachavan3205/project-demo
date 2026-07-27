import 'package:flutter/material.dart';

class FeedButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool busy;

  const FeedButton({super.key, required this.onPressed, this.busy = false});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: busy ? null : onPressed,
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(44),
        backgroundColor: Colors.teal,
      ),
      child: busy ? const CircularProgressIndicator(color: Colors.white) : const Icon(Icons.fastfood, size: 40, color: Colors.white),
    );
  }
}
