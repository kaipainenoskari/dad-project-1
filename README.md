# Personal Finance Tracker

A simple personal finance tracker for recording income and expenses, viewing spending by category, and viewing statistics over time. Built with Flutter and Dart as the First Course Project for the Device-Agnostic Design course.

## Application idea and purpose

The application helps you track your personal finances by:

- **Entering income and spending**: Add transactions with type (income/expense), amount, category, and date.
- **Looking into spending per category**: View a list of categories (Food, Transport, Salary, Shopping, Other) and open a category to see all transactions in that category and the category total.
- **Showing statistics over time**: View total income, total expense, and balance; spending and income by category; and balance by month.

Data is stored locally on your device and persists between application restarts.

## How to use the application

1. **Home screen**: Shows your current balance and shortcuts to Add Entry, Transactions, and Statistics. Under "Spending by category" you can tap a category to see its detail.
2. **Add Entry**: Tap "Add Entry", then fill in Type (Income/Expense), Amount, Category, and Date (YYYY-MM-DD). Tap "Save" to store the transaction. You are returned to the previous screen.
3. **Transactions**: Lists all transactions. Each row shows category, date, and amount (green for income, red for expense). Use the delete icon to remove a transaction.
4. **Category detail**: From the home screen, tap a category name to open that category’s screen. You see all transactions in that category and the total for the category.
5. **Statistics**: View summary (total income, total expense, balance), spending by category, income by category, and balance by month.

The app is responsive: layout adapts for narrow (mobile) and wider (tablet) screens, and content is limited to a maximum width on large screens.

## Running locally

- Install Flutter, then run:
  - `flutter pub get`
  - `flutter run`

## Deployment

**Online version:** https://dad-project-1.web.app
