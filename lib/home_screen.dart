import 'package:couneter_mvvm/theme.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int teamApoints = 0;
  int teamBpoints = 0;
  void addAPoint(int point, String team) {
    setState(() {
      teamApoints += point;
    });
  }

  void addBPoint(int point, String team) {
    setState(() {
      teamBpoints += point;
    });
  }

  void reset() {
    setState(() {
      teamApoints = 0;
      teamBpoints = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CounterApp',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        'Team A',
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      SizedBox(
                        height: 150, // حجم مخصص للرقم
                        child: FittedBox(
                          fit: BoxFit.scaleDown, // يصغر الرقم لو كبر
                          child: Text(
                            teamApoints.toString(),
                            style: Theme.of(context).textTheme.displayLarge,
                          ),
                        ),
                      ),
                      ElevatedButton(
                          style: lightTheme.elevatedButtonTheme.style,
                          onPressed: () {
                            addAPoint(1, 'A');
                          },
                          child: const Text('Add 1 Point')),
                      const SizedBox(
                        height: 20,
                      ),
                      ElevatedButton(
                          style: lightTheme.elevatedButtonTheme.style,
                          onPressed: () {
                            addAPoint(2, 'A');
                          },
                          child: const Text('Add 2 Point')),
                      const SizedBox(
                        height: 20,
                      ),
                      ElevatedButton(
                          style: lightTheme.elevatedButtonTheme.style,
                          onPressed: () {
                            addAPoint(3, 'A');
                          },
                          child: const Text('Add 3 Point')),
                      const SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 200,
                  width: 2,
                  child: VerticalDivider(),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        'Team B',
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      SizedBox(
                        height: 150, // حجم مخصص للرقم
                        child: FittedBox(
                          fit: BoxFit.scaleDown, // يصغر الرقم لو كبر
                          child: Text(
                            teamBpoints.toString(),
                            style: Theme.of(context).textTheme.displayLarge,
                          ),
                        ),
                      ),
                      ElevatedButton(
                          style: lightTheme.elevatedButtonTheme.style,
                          onPressed: () {
                            addBPoint(1, 'B');
                          },
                          child: const Text('Add 1 Point')),
                      const SizedBox(
                        height: 20,
                      ),
                      ElevatedButton(
                          style: lightTheme.elevatedButtonTheme.style,
                          onPressed: () {
                            addBPoint(2, 'B');
                          },
                          child: const Text('Add 2 Point')),
                      const SizedBox(
                        height: 20,
                      ),
                      ElevatedButton(
                          style: lightTheme.elevatedButtonTheme.style,
                          onPressed: () {
                            addBPoint(3, 'B');
                          },
                          child: const Text('Add 3 Point')),
                      const SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            ElevatedButton(
                style: lightTheme.elevatedButtonTheme.style,
                onPressed: () {
                  reset();
                },
                child: const Text('Reset')),
          ],
        ),
      ),
    );
  }
}
