import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../services/hive_service.dart';

class ExpenseList extends StatelessWidget {
  final List<Expense> expenses;
  const ExpenseList({super.key, required this.expenses});

  @override
  Widget build(BuildContext context) {
    final service = HiveService();

    if (expenses.isEmpty) {
      return const Center(child: Text('No expenses yet.'));
    }

    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        final exp = expenses[index];
        return ListTile(
          title: Text(exp.title),
          subtitle: Text(exp.date.toLocal().toString().split(' ')[0]),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('\$${exp.amount.toStringAsFixed(2)}'),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                onPressed: () => service.deleteExpense(index),
              ),
            ],
          ),
        );
      },
    );
  }
}
