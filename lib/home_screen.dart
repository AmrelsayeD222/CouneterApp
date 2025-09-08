import 'package:couneter_mvvm/cubit/counter_state.dart';
import 'package:couneter_mvvm/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:couneter_mvvm/cubit/counter_cubit.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'CounterApp',
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocBuilder<CounterCubit, CounterState>(
            builder: (context, state) {
              return Column(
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
                                  state.teamApoints.toString(),
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                              ),
                            ),
                            ElevatedButton(
                                style: lightTheme.elevatedButtonTheme.style,
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .addPoint(1, 'A');
                                },
                                child: const Text('Add 1 Point')),
                            const SizedBox(
                              height: 20,
                            ),
                            ElevatedButton(
                                style: lightTheme.elevatedButtonTheme.style,
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .addPoint(2, 'A');
                                },
                                child: const Text('Add 2 Point')),
                            const SizedBox(
                              height: 20,
                            ),
                            ElevatedButton(
                                style: lightTheme.elevatedButtonTheme.style,
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .addPoint(3, 'A');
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
                                  state.teamBpoints.toString(),
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                              ),
                            ),
                            ElevatedButton(
                                style: lightTheme.elevatedButtonTheme.style,
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .addPoint(1, 'B');
                                },
                                child: const Text('Add 1 Point')),
                            const SizedBox(
                              height: 20,
                            ),
                            ElevatedButton(
                                style: lightTheme.elevatedButtonTheme.style,
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .addPoint(2, 'B');
                                },
                                child: const Text('Add 2 Point')),
                            const SizedBox(
                              height: 20,
                            ),
                            ElevatedButton(
                                style: lightTheme.elevatedButtonTheme.style,
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .addPoint(3, 'B');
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
                        BlocProvider.of<CounterCubit>(context).reset();
                      },
                      child: const Text('Reset')),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
