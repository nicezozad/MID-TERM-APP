import 'package:flutter/material.dart';

class ParticipantCard extends StatelessWidget {
  const ParticipantCard({
    super.key,
    required this.name,
    required this.amount,
    required this.items,
    this.showToggle = false,
    this.paid = false,
    this.onToggle,
  });
  final String name;
  final double amount;
  final List<String> items;
  final bool showToggle;
  final bool paid;
  final ValueChanged<bool>? onToggle;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Text(amount.toStringAsFixed(2)),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: -6,
            children: items.map((e) => Chip(label: Text(e))).toList(),
          ),
          if (showToggle)
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: const Text('ชำระแล้ว'),
              value: paid,
              onChanged: (v) => onToggle?.call(v ?? false),
            ),
        ],
      ),
    );
  }
}
