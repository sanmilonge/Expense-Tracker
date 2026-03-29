import 'package:expense_tracker/widgets/expenses_list/expense_item.dart';
import 'package:expense_tracker/models/expense_model.dart';
import 'package:flutter/material.dart';

class ExpenseList extends StatelessWidget {
  const ExpenseList({
    super.key,
    required this.expenses,
    this.onRemoveExpense,
    this.onEditExpense,
  });

  final List<Expense> expenses;
  final void Function(Expense expense)? onRemoveExpense;
  final void Function(Expense expense)? onEditExpense;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // padding: EdgeInsets.zero,
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        final expense = expenses[index];

        return Padding(
          padding: const EdgeInsets.fromLTRB(8.0, 6, 8.0, 4),
          child: Dismissible(
            key: ValueKey(expense.id),
            direction: DismissDirection.horizontal,
            background: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.onSecondaryFixedVariant.withGreen(100),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.edit, size: 15, color: Colors.white),
                  SizedBox(width: 4),
                  Text(
                    'Edit',
                    style: TextStyle(fontSize: 15, color: Colors.white),
                  ),
                ],
              ),
            ),
            secondaryBackground: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.centerRight,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Delete',
                    style: TextStyle(fontSize: 15, color: Colors.white),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.delete, size: 15, color: Colors.white),
                ],
              ),
            ),

            confirmDismiss: (direction) async {
              if (direction == DismissDirection.endToStart) {
                // swipe left → ask before deleting
                final shouldDelete =
                    await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text(
                          'Delete expense?',
                          style: TextTheme.of(context).labelMedium,
                        ),
                        content: Text(
                          'Are you sure you want to delete this expense?',
                          style: TextTheme.of(context).displayMedium,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(false),
                            child: const Text('No'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(true),
                            child: const Text('Yes'),
                          ),
                        ],
                      ),
                    ) ??
                    false;

                return shouldDelete; // only dismiss when true
              } else {
                // swipe right → edit, but do NOT dismiss
                if (onEditExpense != null) {
                  onEditExpense!(expense);
                }
                return false; // keep the item in the list
              }
            },

            onDismissed: (direction) {
              if (onRemoveExpense != null) {
                onRemoveExpense!(expense); // this calls _removeExpense above
              }
            },

            child: ExpenseItem(expense),
          ),
        );
      },
    );
  }
}
