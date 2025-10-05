import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/my_transaction.dart';
import '../providers/transaction_provider.dart';

class AddEditScreen extends StatefulWidget {
  static const routeName = '/add-edit';
  const AddEditScreen({super.key});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  void _insert() async {
    if (_titleController.text.isEmpty || _amountController.text.isEmpty) return;

    await context.read<TransactionProvider>().addMyTransaction(
          _titleController.text,
          double.parse(_amountController.text),
          DateTime.now(),
          TransactionType.income,
        );

    _titleController.clear();
    _amountController.clear();

    if (mounted) Navigator.pop(context); // กลับไปหน้าหลักหลังบันทึก
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มรายการใหม่')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'ชื่อรายการ'),
            ),
            TextField(
              controller: _amountController,
              decoration: const InputDecoration(labelText: 'จำนวนเงิน'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _insert,
              child: const Text('บันทึกข้อมูล'),
            ),
          ],
        ),
      ),
    );
  }
}
