import 'package:flutter/material.dart';
import 'dart:math';

class ResistanceResult extends StatelessWidget {
  final double band1;
  final double band2;
  final double multiplier;

  const ResistanceResult({
    super.key,
    required this.band1,
    required this.band2,
    required this.multiplier,
  });

  String calculateResistance(double b1, double b2, double m) {
    if (b1 == -1 || b2 == -1 || m == -1) {
      return "Invalid input";
    }
    int baseValue = (b1 * 10 + b2).toInt();
    int result = (baseValue * pow(10, m)).toInt();
    return "$result Ω";
  }

  @override
  Widget build(BuildContext context) {
    String resistance = calculateResistance(band1, band2, multiplier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resistance Result'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Color band preview
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _colorBox(band1),
                const SizedBox(width: 6),
                _colorBox(band2),
                const SizedBox(width: 6),
                _colorBox(multiplier),
              ],
            ),
            const SizedBox(height: 30),

            Text(
              "Resistance: $resistance",
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Go Back"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _colorBox(double value) {
    return Container(
      width: 35,
      height: 35,
      color: getColor(value),
    );
  }

  Color getColor(double value) {
    switch (value.toInt()) {
      case 0:
        return Colors.black;
      case 1:
        return Colors.brown;
      case 2:
        return Colors.red;
      case 3:
        return Colors.orange;
      case 4:
        return Colors.yellow;
      case 5:
        return Colors.green;
      case 6:
        return Colors.blue;
      case 7:
        return Colors.deepPurple;
      case 8:
        return Colors.grey;
      default:
        return Colors.transparent;
    }
  }
}
