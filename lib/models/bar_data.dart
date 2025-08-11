import 'package:water_tracker/models/individual_bar.dart';

class BarData {
  // properties
  int sunWaterAmount;
  int monWaterAmount;
  int tueWaterAmount;
  int wedWaterAmount;
  int thuWaterAmount;
  int friWaterAmount;
  int satWaterAmount;

  List<IndividualBar> barData = [];

  // constructor
  BarData({
    required this.sunWaterAmount,
    required this.monWaterAmount,
    required this.tueWaterAmount,
    required this.wedWaterAmount,
    required this.thuWaterAmount,
    required this.friWaterAmount,
    required this.satWaterAmount,
  });

  // methods
  // for initializing the data list
  initBarDataList() {
    barData = [
      IndividualBar(width: 10, height: sunWaterAmount),
      IndividualBar(width: 10, height: monWaterAmount),
      IndividualBar(width: 10, height: tueWaterAmount),
      IndividualBar(width: 10, height: wedWaterAmount),
      IndividualBar(width: 10, height: thuWaterAmount),
      IndividualBar(width: 10, height: friWaterAmount),
      IndividualBar(width: 10, height: satWaterAmount),
    ];
  }
}
