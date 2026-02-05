import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, required this.title});

  final String title;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      if(_counter < 100) {
        _counter++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    String buttonState = _counter < 100 ? 'You can still press the button' : 'You have reached the maximum count';
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(buttonState),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            if(_counter % 2 == 0)
              const Text(
                'Even',
                style: TextStyle(color: Colors.green, fontSize: 24),
              )
            else
              const Text(
                'Odd',
                style: TextStyle(color: Colors.red, fontSize: 24),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _counter >= 100 ? null : _incrementCounter,
        child: const Icon(Icons.add_box),
      ),
    );
  }
}