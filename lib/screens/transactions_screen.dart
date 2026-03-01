import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_1/widgets/responsive_wrapper.dart';

import '../controllers/finance_controller.dart';
import '../models/transaction.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FinanceController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.maxContentWidth),
          child: Obx(
            () {
              if (controller.transactions.isEmpty) {
                return const Center(child: Text('No transactions yet.'));
              }
              return ListView(
                padding: const EdgeInsets.all(16),
                children: controller.transactions
                    .map((t) => _TransactionTile(transaction: t))
                    .toList(),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final Transaction transaction;

  const _TransactionTile({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FinanceController>();
    final isIncome = transaction.type == 'income';
    return ListTile(
      title: Text(transaction.category),
      subtitle: Text(transaction.date),
      trailing: Row(
        mainAxisSize: MainAxisSize.min, // Take minimum space to fit
        children: [
          Text(
            '${isIncome ? '+' : '-'} ${transaction.amount.toStringAsFixed(2)}',
            style: TextStyle(
              color: isIncome ? Colors.green : Colors.red,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => controller.delete(transaction),
          ),
        ],
      ),
    );
  }
}
