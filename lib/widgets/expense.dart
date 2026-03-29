import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/widgets/message_text.dart';
import 'package:expense_tracker/models/expense_model.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});
  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
  List<Expense> registeredExpenses = [
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: 'Cinema',
      amount: 15.69,
      date: DateTime.now(),
      category: Category.leisure,
    ),
  ];

  void newExpense() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: NewExpense(_addExpense),
      ),
    );
  }

  void _addExpense(Expense expense) {
    setState(() {
      registeredExpenses.add(expense);
    });
    Navigator.pop(context);
  }

  void _removeExpense(Expense expense) {
    final expenseIndex = registeredExpenses.indexOf(expense);
    setState(() {
      registeredExpenses.removeAt(expenseIndex);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        content: const MessageText('Expense deleted.'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              registeredExpenses.insert(expenseIndex, expense);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(context) {
    final width = MediaQuery.of(context).size.width;
    Widget mainContent = const Center(
      child: Padding(
        padding: EdgeInsets.fromLTRB(0, 0, 0, 50),
        child: Text(
          'No item added yet!',
          style: TextStyle(
            fontSize: 20,
            color: Color.fromARGB(255, 217, 215, 225),
          ),
        ),
      ),
    );
    if (registeredExpenses.isNotEmpty) {
      mainContent = ExpenseList(
        onRemoveExpense: _removeExpense,
        expenses: registeredExpenses,
      );
    }
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: const Color.fromARGB(255, 217, 215, 225),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
        ),
        title: Center(child: const Text('Shopping List')),
        // actions: [
        //   Padding(
        //     padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
        //     child: IconButton(
        //       onPressed: newExpense,
        //       icon: const Icon(Icons.add, color: Colors.black),
        //     ),
        //   ),
        // ],
      ),
      body: width < 600
          ? Column(
              children: [
                SizedBox(
                  height: 200,
                  child: Chart(expenses: registeredExpenses),
                ),
                const SizedBox(height: 2),
                Expanded(child: mainContent),
              ],
            )
          : Row(
              children: [
                Expanded(child: Chart(expenses: registeredExpenses)),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: mainContent,
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: newExpense,
        child: const Icon(Icons.add),
      ),
    );
  }
}
