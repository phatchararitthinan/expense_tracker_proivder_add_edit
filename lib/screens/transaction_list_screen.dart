import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/transaction_provider.dart';
import '../models/my_transaction.dart';
import 'add_edit_screen.dart';

class TransactionListScreen extends StatelessWidget {
  static const routeName = '/';
  const TransactionListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายรับ-รายจ่าย')),
      body: Consumer<TransactionProvider>(
        builder: (context, txProvider, _) {
          if (txProvider.transactions.isEmpty) {
            return const Center(child: Text('ยังไม่มีรายการ'));
          }
          return ListView.builder(
            itemCount: txProvider.transactions.length,
            itemBuilder: (ctx, i) {
              final tx = txProvider.transactions[i];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: tx.type == TransactionType.income
                      ? Colors.green[200]
                      : Colors.red[200],
                  child: Text(
                    tx.type == TransactionType.income ? 'รับ' : 'จ่าย',
                  ),
                ),
                title: Text(tx.title),
                subtitle: Text(DateFormat.yMMMd().format(tx.date)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${tx.amount.toStringAsFixed(2)} ฿',
                      style: TextStyle(
                        color: tx.type == TransactionType.income
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.grey),
                      onPressed: () {
                        context
                            .read<TransactionProvider>()
                            .deleteTransaction(tx.id!);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
