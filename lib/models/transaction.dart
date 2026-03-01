class Transaction {
  final double amount;
  final String type; // 'income' or 'expense'
  final String category;
  final String date; // ISO date string

  Transaction({
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'amount': amount,
        'type': type,
        'category': category,
        'date': date,
      };

  factory Transaction.fromJson(Map<dynamic, dynamic> json) {
    final amountRaw = json['amount'];
    final amount = amountRaw is num
        ? amountRaw.toDouble()
        : (double.tryParse(amountRaw?.toString() ?? '') ?? 0.0);
    return Transaction(
      amount: amount,
      type: json['type'] as String,
      category: json['category'] as String,
      date: json['date'] as String,
    );
  }
}
