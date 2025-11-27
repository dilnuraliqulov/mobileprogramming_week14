import 'package:flutter/material.dart';

class RebuildExample extends StatefulWidget {
  const RebuildExample({super.key});

  @override
  State<RebuildExample> createState() => _RebuildExampleState();
}

class _RebuildExampleState extends State<RebuildExample> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    print('Build called');

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Excessive Rebuild Example')),
        body: Column(
          children: [
            Text('Counter: $counter'),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  counter++;
                });
              },
              child: const Text('Increment'),
            ),
            const Text('Static text that never changes'),
          ],
        ),
      ),
    );
  }
}
