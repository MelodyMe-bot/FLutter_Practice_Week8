import '../models/expense.dart';

class ExpenseRepository {
  // Expense singelExpense = Expense(amount: 45, title: "fake");

  // Future<List<Expense>> fetchExpense() {
  //   // Simulate 5 seconds before returnning the success fetch
  //   return Future.delayed(Duration(seconds: 5), () {
  //     return List<Expense>;
  //   });
  // }

  List<Expense> expenses = [
    Expense(amount: 45, title: "Pizza"),
    Expense(amount: 54, title: "Burger"),
    Expense(amount: 33, title: "Ice-Cream"),
  ];
  Future<List<Expense>> fetchExpense() {
    return Future.delayed(Duration(seconds: 5), () {
      return expenses;
    });
  }
}

class ExpenseException implements Exception {
  final String message;
  ExpenseException(this.message);

  @override
  String toString() => message;
}

final ExpenseRepository expenseRepository =
    ExpenseRepository(); // global access for now
