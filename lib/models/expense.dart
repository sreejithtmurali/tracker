// TODO Implement this library.
class Expense {
  String description;
  String category;
  double amount;
  String date;
  Expense({
    required this.description,
    required this.category,
    required this.amount,
    required this.date,
  });
  Map<String, dynamic> toMap() {
    return {
      'description': description,
      'category': category,
      'amount': amount,
      'date': date,
    };
  }
  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      description: map['description'],
      category: map['category'],
      amount: map['amount'],
      date: map['date'],
    );
  }
}
