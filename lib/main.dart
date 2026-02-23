import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // set counter value
  int _counter = 0;

  void _incrementCounter(int amount) {
      // If amount to add will exceed limit, set counter to limit and give alert message in the snackbar
      if (_counter + amount > 100) {
        _counter = 100;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Rocket fully fueled!"),
            duration: Duration(seconds: 2)
            ),
        );
      }
      else {
      setState(() {
        // Insert at the beginning of the history list to ensure new past values appear at the top of the list
        _counter += amount;
      });
      }
  }

  void _decrementCounter() {
    if (_counter > 0) {
      setState(() {
        _counter--;
      });
    }
  }

  void _resetCounter() {
    if (_counter > 0) {
      setState(() => _counter = 0);
    }
  }

  Color _getCounterColor () {
    if (_counter == 0) {
      return Colors.red;
    }
    if (_counter > 50) {
      return Colors.green;
    }
    else {
      return Colors.yellow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              color: _counter == 100 ? null : _getCounterColor(),
              child: Text(
                _counter == 100 ? '🚀LIFTOFF🚀' : '$_counter',
                style: const TextStyle(fontSize: 50.0),
              ),
            ),
          ),
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: const ButtonStyle(
                  //backgroundColor: WidgetStatePropertyAll<Color>(Colors.red),
                ),
                onPressed: () => _incrementCounter(1),
                child: const Text('Ignite'),
              ),

              SizedBox(width: 12),

              ElevatedButton(
                // If the counter is above 0 decrement it, else do nothing
                onPressed: _counter > 0 ? _decrementCounter : null,
                child: const Text('Decrement'),
              ),
            ],
          ),
          ElevatedButton(
            style: const ButtonStyle(
              backgroundColor: WidgetStatePropertyAll<Color>(Colors.red),
            ),
            // If the counter is above 0 reset to 0, else do nothing
            onPressed: _counter > 0 ? _resetCounter : null,
            child: const Text('RESET'),
          ),
        ]
      )
    );
  }
}