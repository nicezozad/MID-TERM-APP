import 'package:flutter/material.dart';
import 'package:khungold/models/bill_models.dart';

class AddItemDialog extends StatefulWidget {
  final List<Participant> participants;
  const AddItemDialog({super.key, required this.participants});

  @override
  State<AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<AddItemDialog> {
  final _itemFormKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final Set<String> _selectedIds = {};

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('เพิ่มรายการอาหาร'),
        backgroundColor: cs.inversePrimary,
      ),
      body: Form(
        key: _itemFormKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'ชื่อรายการ'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'โปรดระบุชื่อ' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _priceController,
              decoration: const InputDecoration(labelText: 'ราคา'),
              keyboardType: TextInputType.number,
              validator: (v) {
                final d = double.tryParse(v ?? '');
                if (d == null || d <= 0) return 'ระบุราคาที่ถูกต้อง';
                return null;
              },
            ),
            const SizedBox(height: 16),
            const Text('ใครต้องจ่ายรายการนี้บ้าง:'),
            const SizedBox(height: 8),
            ...widget.participants.map(
              (p) => CheckboxListTile(
                title: Text(p.name),
                value: _selectedIds.contains(p.id),
                onChanged: (ok) {
                  setState(() {
                    if (ok == true) {
                      _selectedIds.add(p.id);
                    } else {
                      _selectedIds.remove(p.id);
                    }
                  });
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('ยกเลิก'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: _addItem,
                  child: const Text('เพิ่ม'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addItem() {
    if (!_itemFormKey.currentState!.validate()) return;
    if (_selectedIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('โปรดเลือกผู้เข้าร่วมอย่างน้อย 1 คน')),
      );
      return;
    }
    final newItem = BillItem(
      name: _nameController.text.trim(),
      price: double.parse(_priceController.text),
      participantIds: _selectedIds.toList(),
    );
    Navigator.pop(context, newItem);
  }
}
