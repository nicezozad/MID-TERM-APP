import 'package:flutter/material.dart';
import 'package:midterm_app/services/demo_data_service.dart';
import 'package:midterm_app/models/bill.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: cs.inversePrimary,
        title: const Text('Home'),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        childAspectRatio: 1.4,
        padding: const EdgeInsets.all(12),
        children: [
          _MenuCard(
            icon: Icons.receipt_long,
            label: 'บิลทั้งหมด',
            onTap: () => Navigator.pushNamed(context, '/p01'),
          ),
          _MenuCard(
            icon: Icons.receipt,
            label: 'รายละเอียดบิล (ฉันเป็นเจ้าของ)',
            onTap: () {
              final Bill bill = DemoDataService.ownerBill();
              Navigator.pushNamed(context, '/p02', arguments: bill);
            },
          ),
          _MenuCard(
            icon: Icons.payments,
            label: 'รายละเอียดบิล (ฉันต้องจ่าย)',
            onTap: () {
              final Bill bill = DemoDataService.payerBill();
              Navigator.pushNamed(context, '/p03', arguments: bill);
            },
          ),
          _MenuCard(
            icon: Icons.pages,
            label: 'Blank',
            onTap: () => Navigator.pushNamed(context, '/p99'),
          ),
          _MenuCard(
            icon: Icons.pages,
            label: 'Blank',
            onTap: () => Navigator.pushNamed(context, '/p99'),
          ),
          _MenuCard(
            icon: Icons.settings,
            label: 'Blank',
            onTap: () => Navigator.pushNamed(context, '/p99'),
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: cs.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cs.inversePrimary),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
