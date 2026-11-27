import 'package:flutter/material.dart';

class BottomTotalBar extends StatelessWidget {
  const BottomTotalBar({super.key, required this.total, required this.onReview});

  final double total;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total',
                    style: TextStyle(fontSize: 12, color: Colors.black54)),
                Text('\$${total.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
            FilledButton.icon(
              onPressed: onReview,
              icon: const Icon(Icons.chevron_right),
              label: const Text('Review split'),
              iconAlignment: IconAlignment.end,
            ),
          ],
        ),
      ),
    );
  }
}