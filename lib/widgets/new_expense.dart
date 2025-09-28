import 'package:flutter/material.dart';
import 'package:expense_app/models/expense.dart';

class NewExpense extends StatefulWidget{

  @override
  State<NewExpense> createState(){
    return NewExpenseState();
  }
}

class NewExpenseState extends State<NewExpense>{
  final titleCont = TextEditingController();
  final amountCont = TextEditingController();
  DateTime? selectedDate;


  void pickDate(){
    var now = DateTime.now();
    var firstDate = DateTime(now.year - 1, now.month, now.day);
    showDatePicker(
      context: context,
      firstDate: firstDate,
      lastDate: now,
      currentDate: now,
    ).then((value){
      setState(() {
        selectedDate = value;
      });
    });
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
      padding: EdgeInsets.all(16),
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
              onPressed: (){
                print(titleCont.text);
                print(amountCont.text);
              },
              child: Icon(Icons.done),
            ),
          ]
        ),
        ],
      ),
    );
  }
}