import 'package:flutter/material.dart';

class BillTile extends StatelessWidget {
  const BillTile({
    super.key,
    required this.title,
    required this.total,
    required this.yourOwe,
    required this.paidByYou,
    required this.onTap,
  });
  final String title;
  final double total;
  final double yourOwe;
  final bool paidByYou;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: cs.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cs.inversePrimary),
        ),
        child: Row(
          children: [
            Icon(
              paidByYou ? Icons.task_alt : Icons.receipt_long,
              color: paidByYou ? cs.primary : cs.secondary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('รวมบิล: ${total.toStringAsFixed(2)} บาท'),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'คุณต้องจ่าย',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                Text(
                  yourOwe.toStringAsFixed(2),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
