import 'package:flutter/material.dart';
import 'package:your_app_name/db/db_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Optional: test insert
  await DBHelper.insertExpense({
    'title': 'Sample Expense',
    'amount': 100.0,
    'date': DateTime.now().toIso8601String(),
    'category': 'Food',
  });

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expenses')),
      body: FutureBuilder(
        future: DBHelper.getExpenses(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final expenses = snapshot.data ?? [];
          return ListView.builder(
            itemCount: expenses.length,
            itemBuilder: (context, index) {
              final exp = expenses[index];
              return ListTile(
                title: Text(exp['title']),
                subtitle: Text('${exp['category']} | ${exp['date']}'),
                trailing: Text('₹ ${exp['amount']}'),
              );
            },
          );
        },
      ),
    );
  }
}
