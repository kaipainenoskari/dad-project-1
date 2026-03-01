import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_1/widgets/responsive_wrapper.dart';

import '../controllers/finance_controller.dart';

class CategoryDetailScreen extends StatelessWidget {
  const CategoryDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryId = Get.parameters['id'] ?? '';
    final category = Uri.decodeComponent(categoryId);
    final controller = Get.find<FinanceController>();
    return Scaffold(
      appBar: AppBar(title: Text('Category: $category')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.maxContentWidth),
          child: Obx(
            () {
              final list = controller.byCategory(category);
              final total = controller.totalForCategory(category);
              if (list.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('No transactions in this category.'),
                      const SizedBox(height: 8),
                      Text('Total: ${total.toStringAsFixed(2)}'),
                    ],
                  ),
                );
              }
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Total: ${total.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...list.map(
                    (t) => ListTile(
                      title: Text(
                        '${t.type == 'income' ? '+' : '-'} ${t.amount.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: t.type == 'income' ? Colors.green : Colors.red,
                        ),
                      ),
                      subtitle: Text(t.date),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
