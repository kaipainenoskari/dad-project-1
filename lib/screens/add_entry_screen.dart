import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:project_1/widgets/responsive_wrapper.dart';

import '../controllers/finance_controller.dart';
import '../models/transaction.dart';

class AddEntryScreen extends StatelessWidget {
  const AddEntryScreen({super.key});

  static final _formKey = GlobalKey<FormBuilderState>();

  void _submit() {
    if (_formKey.currentState!.saveAndValidate()) {
      final v = _formKey.currentState!.value;
      final typeRaw = v['type'];
      final type = typeRaw is String
          ? typeRaw.toLowerCase()
          : 'expense';

      final amountRaw = v['amount'];
      final amount = amountRaw is num
          ? amountRaw.toDouble()
          : (double.tryParse(amountRaw?.toString() ?? '') ?? 0.0);

      final categoryRaw = v['category'];
      final category = categoryRaw is String
          ? categoryRaw
          : 'Other';

      final dateRaw = v['date'];
      final date = dateRaw is String
          ? dateRaw
          : (dateRaw == null ? _today() : dateRaw.toString());

      final transaction = Transaction(
        amount: amount,
        type: type,
        category: category,
        date: date,
      );
      Get.find<FinanceController>().add(transaction);
      _formKey.currentState?.reset();
      Get.back();
    }
  }

  String _today() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Entry')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.maxContentWidth),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: FormBuilder(
              key: _formKey,
              initialValue: {
                'type': 'expense',
                'date': _today(),
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FormBuilderDropdown<String>(
                    name: 'type',
                    decoration: const InputDecoration(
                      labelText: 'Type',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'income', child: Text('Income')),
                      DropdownMenuItem(value: 'expense', child: Text('Expense')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  FormBuilderTextField(
                    name: 'amount',
                    decoration: const InputDecoration(
                      labelText: 'Amount',
                      hintText: '0.00',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                      FormBuilderValidators.numeric(),
                    ]),
                  ),
                  const SizedBox(height: 16),
                  FormBuilderDropdown<String>(
                    name: 'category',
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      border: OutlineInputBorder(),
                    ),
                    items: FinanceController.categories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  FormBuilderTextField(
                    name: 'date',
                    decoration: const InputDecoration(
                      labelText: 'Date',
                      hintText: 'YYYY-MM-DD',
                      border: OutlineInputBorder(),
                    ),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: FormBuilderValidators.required(),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Save'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
