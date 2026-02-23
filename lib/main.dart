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
            content: Text("Rocket already launched!"),
            duration: Duration(seconds: 2)
            ),
        );
      }
      else {
      setState(() {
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

  // Returns color depending on counter's value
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
              child: Text(
                // If the counter is at 100, display liftoff message. Else, display the number of the counter
                _counter == 100 ? '🚀LIFTOFF🚀' : '$_counter',
                // If the counter is at 100, do not color liftoff message. Else, get color for the numbers
                style: TextStyle(fontSize: 50.0, color: _counter == 100 ? null : _getCounterColor()),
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