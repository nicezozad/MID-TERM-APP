import 'package:flutter/material.dart';
import 'package:midterm_app/models/bill.dart';
import 'package:midterm_app/pages/p00_home_page.dart';
import 'package:midterm_app/pages/p01_bills_page.dart';
import 'package:midterm_app/pages/p02_bill_detail_owner_page.dart';
import 'package:midterm_app/pages/p03_bill_detail_payer_page.dart';
import 'package:midterm_app/pages/p99_blank_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khunthong Mini',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/p00',
      routes: {
        '/p00': (_) => const HomePage(),
        '/p01': (_) => const BillsPage(),
        '/p99': (_) => const BlankPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/p02') {
          final bill = settings.arguments as Bill;
          return MaterialPageRoute(
            builder: (_) => BillDetailOwnerPage(bill: bill),
          );
        }
        if (settings.name == '/p03') {
          final bill = settings.arguments as Bill;
          return MaterialPageRoute(
            builder: (_) => BillDetailPayerPage(bill: bill),
          );
        }
        return MaterialPageRoute(builder: (_) => const HomePage());
      },
    );
  }
}
