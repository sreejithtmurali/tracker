// TODO Implement this library.
import 'package:flutter/material.dart';
import 'db_helper.dart';
import 'expense.dart';

class ExpenseProvider with ChangeNotifier {
  List<Expense> _expenses = [];
  double _total = 0.0;
  List<Expense> get expenses => _expenses;
  double get total => _total;
  Future<void> loadExpenses() async {
    final dataList = await DBHelper().getExpenses();
    _expenses = dataList.map((e) => Expense.fromMap(e)).toList();
    _total = _expenses.fold(0.0, (sum, item) => sum + item.amount);
    notifyListeners();
  }
  Future<void> addExpense(Expense expense) async {
    await DBHelper().insertExpense(expense.toMap());
    await loadExpenses();
  }
  Future<void> deleteExpense(int id) async {
    await DBHelper().deleteExpense(id);
    await loadExpenses();
  }
}
