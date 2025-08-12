import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/data/value_notifier.dart';
import 'package:shopping_app/models/cart.dart';
import 'package:shopping_app/pages/start_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isSwitched,
      builder: (context, value, child) {
        return ChangeNotifierProvider(
          create: (context) => Cart(),
          builder: (context, child) => MaterialApp(
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.grey.shade300,
                brightness: value ? Brightness.dark : Brightness.light,
              ),
            ),
            debugShowCheckedModeBanner: false,
            home: StartPage(),
          ),
        );
      },
    );
  }
}
