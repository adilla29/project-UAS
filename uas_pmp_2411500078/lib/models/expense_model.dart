class ExpenseModel {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String category;

  ExpenseModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'category': category,
    };
  }

  factory ExpenseModel.fromMap(Map<dynamic, dynamic> map) {
    return ExpenseModel(
      id: map['id']?.toString() ?? '',
      title: map['title'] ?? '',
      amount: map['amount'] is int ? (map['amount'] as int).toDouble() : (map['amount'] ?? 0.0),
      date: DateTime.parse(map['date'] ?? DateTime.now().toIso8601String()),
      category: map['category'] ?? 'Lainnya',
    );
  }
}