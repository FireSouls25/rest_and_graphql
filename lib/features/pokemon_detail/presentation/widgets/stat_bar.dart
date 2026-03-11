import 'package:flutter/material.dart';
import '../../../../core/constants/type_colors.dart';

class StatBar extends StatelessWidget {
  final String name;
  final int value;

  const StatBar({super.key, required this.name, required this.value});

  @override
  Widget build(BuildContext context) {
    final percentage = (value / 255).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              name.toUpperCase(),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.black54,
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 40,
            child: Text(
              value.toString(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: percentage,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation<Color>(
                  value > 150
                      ? Colors.green
                      : value > 100
                      ? Colors.orange
                      : Colors.red,
                ),
                minHeight: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
