import 'package:expense_app/widgets/expense/expenses_list.dart';
import 'package:expense_app/models/expense.dart';
import 'package:expense_app/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {

  final List<Expense> _list = [
    Expense(
      title: 'Flutter Course',
      amount: 20.00,
      date: DateTime.now(),
      category: Category.food,
    ),
    Expense(
      title: 'Travel agency',
      amount: 90.21,
      date: DateTime.now(),
      category: Category.leisure,
    ),
    Expense(
      title: 'Mobile app',
      amount: 15.92,
      date: DateTime.now(),
      category: Category.work,
    ),
  ];


  void openAddExpenseOverlay(){
    showModalBottomSheet(context: context, builder: (ctx) => NewExpense());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expense Tracker'),
        actions: [
          IconButton(
            onPressed:openAddExpenseOverlay,
            icon: Icon(Icons.add),
            ),
        ],
      ),
      body: Column(
        children: [
          Text('Chart here'),
          Expanded(child: ExpensesList(expenses: _list)),
          ],
      ),
    );
  }
}
