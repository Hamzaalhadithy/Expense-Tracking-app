import 'package:expense_app/models/expense.dart';
import 'package:expense_app/widgets/expense/expense_item.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  ExpensesList({super.key, required this.expenses});

  List<Expense> expenses;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (ctx, idx,) => ExpenseItem(expenses[idx]),
    );
  }
}
