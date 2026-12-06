class TransactionModel {
  int? id;
  String title;
  String category;
  String type;
  double amount;
  String date;
  String note;

  TransactionModel({
    this.id,
    required this.title,
    required this.category,
    required this.type,
    required this.amount,
    required this.date,
    required this.note,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'type': type,
      'amount': amount,
      'date': date,
      'note': note,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as int?,
      title: map['title'] ?? '',
      category: map['category'] ?? '',
      type: map['type'] ?? '',
      amount: (map['amount'] as num).toDouble(),
      date: map['date'] ?? '',
      note: map['note'] ?? '',
    );
  }
}