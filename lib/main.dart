import 'package:flutter/material.dart';

void main() {
  runApp(const AdaptedTimeApp());
}

class AdaptedTimeApp extends StatelessWidget {
  const AdaptedTimeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Adapted Time',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final weightController = TextEditingController();
  final doseController = TextEditingController();
  final timeController = TextEditingController();

  double adaptedTime = 0;
  double ratio = 0;

  void calculate() {

    double weight = double.parse(weightController.text);

    double dose = double.parse(doseController.text);

    double stdTime = double.parse(timeController.text);

    setState(() {

      ratio = dose / weight;

      adaptedTime =
          stdTime * (1 - ((ratio - 0.08) / 0.08));

    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Adapted Time Calculator"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Patient Weight (kg)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: doseController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Injected Dose (mCi)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: timeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Standard Time (s)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: calculate,

                child: const Text("Calculate"),

              ),

            ),

            const SizedBox(height: 40),

            Text(
              "Ratio: ${ratio.toStringAsFixed(3)}",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 10),

            Text(
              "Adapted Time",
              style: TextStyle(
                fontSize: 22,
                color: Colors.grey[700],
              ),
            ),

            Text(
              "${adaptedTime.toStringAsFixed(1)} s",
              style: const TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],

        ),

      ),

    );

  }

}