import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Calculator',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      debugShowCheckedModeBanner: false,
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  CalculatorPageState createState() => CalculatorPageState();
}

class CalculatorPageState extends State<CalculatorPage> {
  String currentInput = '';
  List<String> history = [];
  double? lastResult;

  void onButtonPressed(String value) {
    setState(() {
      // Jika menekan angka setelah perhitungan sebelumnya selesai
      if ('0123456789.'.contains(value) && lastResult != null) {
        // pindahkan perhitungan terakhir ke riwayat
        history.add(currentInput + '=' + lastResult.toString());
        currentInput = value; // mulai input baru
        lastResult = null;
        return;
      }

      if (value == '=') {
        try {
          lastResult = _calculate(currentInput);
          // hasil ditampilkan sebagai input (tetap di bawah)
          currentInput = currentInput + '=' + lastResult.toString();
        } catch (e) {
          currentInput = 'Error';
        }
      } else {
        currentInput += value;
      }
    });
  }

  double _calculate(String input) {
    List<String> numbers = [];
    List<String> operators = [];
    String currentNumber = '';

    for (int i = 0; i < input.length; i++) {
      String char = input[i];
      if ('0123456789.'.contains(char)) {
        currentNumber += char;
      } else if ('+-*/'.contains(char)) {
        numbers.add(currentNumber);
        operators.add(char);
        currentNumber = '';
      }
    }
    numbers.add(currentNumber);

    double res = double.parse(numbers[0]);
    for (int i = 0; i < operators.length; i++) {
      double next = double.parse(numbers[i + 1]);
      switch (operators[i]) {
        case '+':
          res += next;
          break;
        case '-':
          res -= next;
          break;
        case '*':
          res *= next;
          break;
        case '/':
          res /= next;
          break;
      }
    }
    return res;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Calculator')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              alignment: Alignment.bottomRight,
              child: SingleChildScrollView(
                reverse: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: history
                      .map((h) => Text(
                            h,
                            style: const TextStyle(fontSize: 18, color: Colors.grey),
                          ))
                      .toList(),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            alignment: Alignment.centerRight,
            child: Text(
              currentInput,
              style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
          ),
          const Divider(),
          buildButtonRow(['7', '8', '9', '/']),
          buildButtonRow(['4', '5', '6', '*']),
          buildButtonRow(['1', '2', '3', '-']),
          buildButtonRow(['0', '.', '=', '+']),
        ],
      ),
    );
  }

  Widget buildButtonRow(List<String> buttons) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: buttons.map((btn) {
        return Padding(
          padding: const EdgeInsets.all(4.0),
          child: ElevatedButton(
            onPressed: () => onButtonPressed(btn),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(70, 70),
            ),
            child: Text(btn, style: const TextStyle(fontSize: 24)),
          ),
        );
      }).toList(),
    );
  }
}
