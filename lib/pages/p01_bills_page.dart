import 'package:flutter/material.dart';
import 'package:midterm_app/components/bill_summary_card.dart';
import 'package:midterm_app/components/bill_tile.dart';
import 'package:midterm_app/components/empty_state.dart';
import 'package:midterm_app/controllers/bill_controller.dart';
import 'package:midterm_app/models/bill.dart';
import 'package:midterm_app/services/demo_data_service.dart';

class BillsPage extends StatefulWidget {
  const BillsPage({super.key});
  @override
  State<BillsPage> createState() => _BillsPageState();
}

class _BillsPageState extends State<BillsPage> {
  late List<Bill> _bills;
  final _controller = BillController();

  @override
  void initState() {
    super.initState();
    _bills = [DemoDataService.ownerBill(), DemoDataService.payerBill()];
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final sumOwe = _controller.sumOwe(_bills);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: cs.inversePrimary,
        title: const Text('บิลทั้งหมด'),
      ),
      body: Column(
        children: [
          BillSummaryCard(total: sumOwe),
          Expanded(
            child: _bills.isEmpty
                ? const EmptyState(
                    icon: Icons.receipt_long,
                    text: 'ยังไม่มีบิล',
                  )
                : ListView.builder(
                    itemCount: _bills.length,
                    itemBuilder: (context, i) {
                      final b = _bills[i];
                      return BillTile(
                        title: b.title,
                        total: b.total,
                        yourOwe: b.yourOweDisplay(),
                        paidByYou: b.paidByYou,
                        onTap: () async {
                          final route = b.ownerIsYou ? '/p02' : '/p03';
                          final updated =
                              await Navigator.pushNamed(
                                    context,
                                    route,
                                    arguments: b,
                                  )
                                  as Bill?;
                          if (updated != null) {
                            setState(() => _bills[i] = updated);
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
