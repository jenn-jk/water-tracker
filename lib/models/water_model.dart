class WaterModel {
  // properties
  String? id;
  double amount;
  DateTime dateTime;
  String units;

  // constructor
  WaterModel({
    this.id,
    required this.amount,
    required this.units,
    required this.dateTime,
  });

  // methods
  // 1. sending data to the firebase database - the data has to be a map
  Map<String, dynamic> toJson() {
    Map<String, dynamic> waterData = {
      "amount": amount,
      "dateTime": DateTime.now(),
      "units": units,
    };

    return waterData;
  }

  // 2. reading water data from firebase and making a water object out of it
  // the water data is returned as a Map by the database
  factory WaterModel.fromJson(Map<String, dynamic> waterData, String id) {
    return WaterModel(
      amount: waterData["amount"],
      units: waterData["units"],
      id: id,
      dateTime: waterData["dateTime"],
    );
  }
}
