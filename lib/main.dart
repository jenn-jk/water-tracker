import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:water_tracker/pages/home.dart';
import 'package:water_tracker/providers/water_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => WaterProvider(),
      child: MaterialApp(
        title: 'Water Tracker',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.tealAccent),
        ),
        home: HomePage(),
      ),
    );
  }
}
