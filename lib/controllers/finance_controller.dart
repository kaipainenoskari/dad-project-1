import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';

import '../models/transaction.dart';

class FinanceController extends GetxController {
  final storage = Hive.box('storage');

  final transactions = <Transaction>[].obs;

  static const List<String> categories = [
    'Food',
    'Transport',
    'Salary',
    'Shopping',
    'Other',
  ];

  FinanceController() {
    final stored = storage.get('transactions');
    if (stored != null && stored is List) {
      transactions.value = stored
          .map((e) => Transaction.fromJson(Map<dynamic, dynamic>.from(e as Map)))
          .toList();
    } else {
      storage.put('transactions', []);
    }
  }

  void _save() {
    storage.put(
      'transactions',
      transactions.map((t) => t.toJson()).toList(),
    );
  }

  void add(Transaction transaction) {
    transactions.add(transaction);
    _save();
  }

  void delete(Transaction transaction) {
    transactions.remove(transaction);
    transactions.refresh();
    _save();
  }

  List<Transaction> byCategory(String category) {
    return transactions.where((t) => t.category == category).toList();
  }

  double totalIncome() {
    return transactions
        .where((t) => t.type == 'income')
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double totalExpense() {
    return transactions
        .where((t) => t.type == 'expense')
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double balance() => totalIncome() - totalExpense();

  double totalForCategory(String category) {
    return byCategory(category).fold(0.0, (sum, t) {
      if (t.type == 'income') return sum + t.amount;
      return sum - t.amount;
    });
  }

  /// Spending per category (expenses only) for statistics
  Map<String, double> spendingByCategory() {
    final map = <String, double>{};
    for (final t in transactions) {
      if (t.type == 'expense') {
        map[t.category] = (map[t.category] ?? 0) + t.amount;
      }
    }
    return map;
  }

  /// Income per category for statistics
  Map<String, double> incomeByCategory() {
    final map = <String, double>{};
    for (final t in transactions) {
      if (t.type == 'income') {
        map[t.category] = (map[t.category] ?? 0) + t.amount;
      }
    }
    return map;
  }

  /// Group transaction dates by month (YYYY-MM) for over time statistics
  Map<String, double> balanceByMonth() {
    final map = <String, double>{};
    for (final t in transactions) {
      final month = t.date.length >= 7 ? t.date.substring(0, 7) : t.date;
      final sign = t.type == 'income' ? 1.0 : -1.0;
      map[month] = (map[month] ?? 0) + (t.amount * sign);
    }
    return map;
  }
}
