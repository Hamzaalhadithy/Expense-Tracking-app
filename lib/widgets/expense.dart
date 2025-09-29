import 'package:expense_app/widgets/chart/chart.dart';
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
    showModalBottomSheet(context: context,isScrollControlled: true ,builder: (ctx) => NewExpense(onAddExpense: addExpnse,));
  }

  void addExpnse(Expense expense){
    setState(() {
      _list.add(expense);
    });
  }

  void deleteExpense(Expense expense){
    final index = _list.indexOf(expense);
    setState(() {
      _list.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Expense deleted'),
        duration: Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo', 
          onPressed: (){
            setState(() {
              _list.insert(index, expense);
            });
          },
        ),
      ),
      );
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
          Chart(expenses: _list,),
          Expanded(child: ExpensesList(expenses: _list, onDeleteExpense: deleteExpense)),
          ],
      ),
    );
  }
}
