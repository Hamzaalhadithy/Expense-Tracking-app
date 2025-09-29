import 'package:flutter/material.dart';
import 'package:expense_app/models/expense.dart';

class NewExpense extends StatefulWidget{
  const NewExpense({super.key, required this.onAddExpense});

  final void Function(Expense expense) onAddExpense;

  @override
  State<NewExpense> createState(){
    return NewExpenseState();
  }
}

class NewExpenseState extends State<NewExpense>{
  final titleCont = TextEditingController();
  final amountCont = TextEditingController();
  DateTime? selectedDate;
  Category selectedCategory = Category.leisure;


  void pickDate(){
    var now = DateTime.now();
    var firstDate = DateTime(now.year - 1, now.month, now.day);
    showDatePicker(
      context: context,
      firstDate: firstDate,
      lastDate: now,
      currentDate: now,
      initialDate: now,
    ).then((value){
      setState(() {
        selectedDate = value;
      });
    });
  }

  void saveExpenseData(){
    final amount = double.tryParse(amountCont.text,);
    final isAmountInvalid = amount == null || amount <= 0;
    if( titleCont.text.trim().isEmpty || isAmountInvalid || selectedDate == null){
      showDialog(context: context, builder: (ctx) => AlertDialog(
        title: Text("Invalid Input"),
        content: Text('Please make sure input is valid'),
        actions: [
          TextButton(
            onPressed: (){
              Navigator.pop(ctx);
            },
            child: Text("Okay"),
          ),
        ],
      ));
      return;
    }

    widget.onAddExpense(
      Expense(
        title: titleCont.text.trim(),
        amount: amount,
        date: selectedDate!,
        category: selectedCategory,
      ),
    );

    Navigator.pop(context);
    
  }

  @override
  void dispose() {
    titleCont.dispose();
    amountCont.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 50, 16, 16),
      child: Column(
        children: [
          TextField(
            controller: titleCont,
            decoration: InputDecoration(
              label: Text('Title'),
            ),
            maxLength: 50,
          ),
          Row(
            children: [
              Expanded(
                child:TextField(
                  controller: amountCont,
                  decoration: InputDecoration(
                    label: Text('Amount'),
                    prefixText: '\$ ', 
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              SizedBox(width: 10,),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(selectedDate == null ? 'No date' : formatter.format(selectedDate!)),
                    SizedBox(width: 5,),
                    IconButton(
                      onPressed: pickDate,
                      icon: Icon(Icons.date_range),
                    ),
                  ],
                ),
              ),
            ],
          ),
        Row(
          children: [
            DropdownButton(
              value: selectedCategory,
              items: Category.values.map((category){
                return DropdownMenuItem(
                  value: category,
                  child: Row(
                    children: [
                      Icon(categoryIcons[category]),
                      SizedBox(width: 5,),
                      Text(
                        category.name.toUpperCase(),
                        style: TextStyle(
                          color: Colors.black
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(), 
              onChanged: (value){
                if(value == null){
                  return;
                }
                setState(() {
                  selectedCategory = value;
                });
              },
              ),
            Spacer(),
            ElevatedButton(
              onPressed: (){
                Navigator.pop(context);
              },
              child: Icon(Icons.cancel, color: Colors.white,),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
            ),
            SizedBox(width: 10,),
            ElevatedButton(
              onPressed: saveExpenseData,
              child: Icon(Icons.done),
            ),
          ]
        ),
        ],
      ),
    );
  }
}