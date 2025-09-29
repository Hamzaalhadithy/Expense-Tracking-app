import 'package:expense_app/models/expense.dart';
import 'package:expense_app/widgets/expense/expense_item.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  ExpensesList({
    super.key,
    required this.expenses,
    required this.onDeleteExpense,
  });

  final void Function(Expense expense) onDeleteExpense;
  List<Expense> expenses;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (ctx, idx) => Dismissible(
        key: ValueKey(expenses[idx]),
        background: Container(
          color: Theme.of(context).colorScheme.error.withOpacity(0.75),
          margin: EdgeInsets.symmetric(horizontal: Theme.of(context).cardTheme.margin!.horizontal),
        ),
        child: ExpenseItem(expenses[idx]),
        onDismissed: (direction){
          onDeleteExpense(expenses[idx]);
        },
      ),
    );
  }
}
