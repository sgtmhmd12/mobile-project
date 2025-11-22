import 'package:flutter/material.dart';
import 'resistance_result.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double band1 = -1;
  double band2 = -1;
  double multiplier = -1;

  final Map<String, double> colorCode = {
    'black': 0,
    'brown': 1,
    'red': 2,
    'orange': 3,
    'yellow': 4,
    'green': 5,
    'blue': 6,
    'violet': 7,
    'grey': 8,
  };

  final List<Map<String, dynamic>> colorBoxes = [
    {'color': Colors.black, 'name': 'Black → 0'},
    {'color': Colors.brown, 'name': 'Brown → 1'},
    {'color': Colors.red, 'name': 'Red → 2'},
    {'color': Colors.orange, 'name': 'Orange → 3'},
    {'color': Colors.yellow, 'name': 'Yellow → 4'},
    {'color': Colors.green, 'name': 'Green → 5'},
    {'color': Colors.blue, 'name': 'Blue → 6'},
    {'color': Colors.purple, 'name': 'Violet → 7'},
    {'color': Colors.grey, 'name': 'Grey → 8'},
  ];

  double parseBand(String input) {
    input = input.trim().toLowerCase();

    if (input.isEmpty) return -1;

    // If it's a digit
    final numValue = double.tryParse(input);
    if (numValue != null) {
      return numValue;
    }

    // If it's a valid color
    if (colorCode.containsKey(input)) {
      return colorCode[input]!;
    }

    return -1; // invalid input
  }

  void navigateToResult() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResistanceResult(
          band1: band1,
          band2: band2,
          multiplier: multiplier,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resistor Calculator"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 10),
              const Text(
                "Color Code Reference",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: colorBoxes.map((box) {
                  return Container(
                    width: 100,
                    height: 45,
                    decoration: BoxDecoration(
                      color: box['color'],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      box['name'],
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 30),

              _buildInput("Band 1 (color or number)", (v) {
                band1 = parseBand(v);
              }),
              const SizedBox(height: 15),

              _buildInput("Band 2 (color or number)", (v) {
                band2 = parseBand(v);
              }),
              const SizedBox(height: 15),

              _buildInput("Multiplier (color or number)", (v) {
                multiplier = parseBand(v);
              }),
              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: navigateToResult,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(200, 50),
                ),
                child: const Text("Calculate", style: TextStyle(fontSize: 20)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(String hint, Function(String) onChange) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      style: const TextStyle(fontSize: 18),
      onChanged: onChange,
    );
  }
}
