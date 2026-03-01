import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_1/widgets/responsive_wrapper.dart';

import '../controllers/finance_controller.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FinanceController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.maxContentWidth),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Obx(
              () {
                final income = controller.totalIncome();
                final expense = controller.totalExpense();
                final balance = controller.balance();
                final byMonthValues = controller.balanceByMonth();
                final spendingByCategoryValues = controller.spendingByCategory();
                final incomeByCategoryValues = controller.incomeByCategory();
                final months = byMonthValues.keys.toList()..sort(); // Use cascade operator to sort and set the months list
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _statRow('Total income', income, Colors.green),
                            _statRow('Total expense', expense, Colors.red),
                            _statRow('Balance', balance, balance >= 0 ? Colors.green : Colors.red),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text('Spending by category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    if (spendingByCategoryValues.isEmpty)
                      const Text('No expenses yet.')
                    else
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: spendingByCategoryValues.entries
                                .map((e) => ListTile(
                                      title: Text(e.key),
                                      trailing: Text(e.value.toStringAsFixed(2)),
                                    ))
                                .toList(),
                          ),
                        ),
                      ),
                    const SizedBox(height: 24),
                    const Text('Income by category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    if (incomeByCategoryValues.isEmpty)
                      const Text('No income yet.')
                    else
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: incomeByCategoryValues.entries
                                .map((e) => ListTile(
                                      title: Text(e.key),
                                      trailing: Text(e.value.toStringAsFixed(2)),
                                    ))
                                .toList(),
                          ),
                        ),
                      ),
                    const SizedBox(height: 24),
                    const Text('Balance by month', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    if (months.isEmpty)
                      const Text('No data yet.')
                    else
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: months
                                .map((m) => ListTile(
                                      title: Text(m),
                                      trailing: Text(
                                        (byMonthValues[m] ?? 0).toStringAsFixed(2),
                                        style: TextStyle(
                                          color: (byMonthValues[m] ?? 0) >= 0 ? Colors.green : Colors.red,
                                        ),
                                      ),
                                    ))
                                .toList(),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _statRow(String label, double value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value.toStringAsFixed(2),
            style: TextStyle(color: color),
          ),
        ],
      ),
    );
  }
}
