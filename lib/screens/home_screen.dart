import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/finance_controller.dart';
import '../widgets/responsive_wrapper.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FinanceController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Finance Tracker')),
      body: MaxWidthWrapper(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ResponsiveWidget(
            mobile: _buildContent(controller, false),
            tablet: _buildContent(controller, true),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(FinanceController controller, bool isTablet) {
    final navSection = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Obx(
          () => Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Balance', style: TextStyle(fontSize: 16)),
                  Text(
                    controller.balance().toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: () => Get.toNamed('/add'),
          icon: const Icon(Icons.add),
          label: const Text('Add Entry'),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: () => Get.toNamed('/transactions'),
          icon: const Icon(Icons.list),
          label: const Text('Transactions'),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: () => Get.toNamed('/statistics'),
          icon: const Icon(Icons.bar_chart),
          label: const Text('Statistics'),
        ),
      ],
    );
    final categorySection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Spending by category', style: TextStyle(fontSize: 16)),
        const SizedBox(height: 8),
        ...FinanceController.categories.map(
          (category) => ListTile(
            title: Text(category),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Get.toNamed('/category/${Uri.encodeComponent(category)}'), // Encode the category name to avoid special characters in the URL
          ),
        ),
      ],
    );
    if (isTablet) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: navSection),
          const SizedBox(width: 24),
          Expanded(child: categorySection),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        navSection,
        const SizedBox(height: 24),
        categorySection,
      ],
    );
  }
}
