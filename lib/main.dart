import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import 'controllers/finance_controller.dart';
import 'screens/add_entry_screen.dart';
import 'screens/category_detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/statistics_screen.dart';
import 'screens/transactions_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('storage');
  Get.lazyPut<FinanceController>(() => FinanceController());
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Finance Tracker',
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const HomeScreen()),
        GetPage(name: '/add', page: () => const AddEntryScreen()),
        GetPage(name: '/transactions', page: () => const TransactionsScreen()),
        GetPage(name: '/category/:id', page: () => CategoryDetailScreen()),
        GetPage(name: '/statistics', page: () => const StatisticsScreen()),
      ],
    );
  }
}
