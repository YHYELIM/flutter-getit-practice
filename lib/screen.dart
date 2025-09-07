import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get_it_starter/main.dart';
import 'package:get_it_starter/model.dart';

// TODO: GetIt 을 사용하여 카운터 앱이 동작하도록 변경하세요.
// - 단, Screen 내에 변수는 없어야 한다. (ex. counter)


class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('get_it'),
        actions: [
          IconButton(
            onPressed: onChangedMode,
            icon: const Icon(CupertinoIcons.arrow_2_squarepath),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              locator.get<CounterModel>().counter.toString(),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
        floatingActionButton: FloatingActionButton(
        onPressed: execute,
        child: Icon(locator.get<CounterModeModel>().counterMode.icon),
      ),
    );
  }

  // 상단 아이콘 버튼 호출 함수
  void onChangedMode() {
    setState(() {
      locator.get<CounterModeModel>().toggleMode();
    });
  }

  // floating 버튼 호출 함수
  void execute() {
    setState(() {
      switch (locator.get<CounterModeModel>().counterMode) {
        case CounterMode.plus:
      locator.get<CounterModel>().increment();
        case CounterMode.minus:
          locator.get<CounterModel>().decrement();
      }
    });
  }
}

extension on CounterMode {
  IconData get icon {
    switch (this) {
      case CounterMode.plus:
        return CupertinoIcons.add;
      case CounterMode.minus:
        return CupertinoIcons.minus;
    }
  }
}
