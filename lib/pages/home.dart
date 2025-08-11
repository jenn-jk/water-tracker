import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:water_tracker/providers/water_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController waterAmountController = TextEditingController();

  // a method for adding water
  void addWater() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Water Tracker"),
          content: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: waterAmountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Water Amount",
                ),
              ),

              TextButton(
                onPressed: () => {},
                    // saveWater(double.parse(waterAmountController.text)),
                child: Text("Save"),
              ),

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Cancel"),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WaterProvider>(
      builder: (BuildContext context, value, Widget? child) =>
      Scaffold(
        backgroundColor: Theme.of(context).colorScheme.onSecondary,
        appBar: AppBar(
          title: Text("Water Tracker"),
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          elevation: 10,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => addWater(),
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
