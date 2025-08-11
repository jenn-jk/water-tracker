import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:water_tracker/models/water_model.dart';

class WaterProvider extends ChangeNotifier {
  // properties
  List<WaterModel> waterDataList = [];

  // methods
  void saveWater(WaterModel water) async {
    // firebase url https://water-tracker-331e8-default-rtdb.asia-southeast1.firebasedatabase.app/
    var url = Uri.https(
      "water-tracker-331e8-default-rtdb.asia-southeast1.firebasedatabase.app",
      "water.json",
    );

    Map<String, String> requestHeaders = {"Content-Type": "application/json"};

    Map<String, dynamic> requestBody = {
      "amount": water.amount,
      "unit": "ml",
      "dateTime": DateTime.now().toString(),
    };

    var response = await http.post(
      url,
      headers: requestHeaders,
      body: json.encode(requestBody),
    );
    
    if (response.statusCode == 200) {
      print(response.body);
    } else {
      print("data not saved");
    }

    notifyListeners();
  }

}
