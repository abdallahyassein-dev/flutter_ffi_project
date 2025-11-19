import 'package:flutter/material.dart';
import 'native_add.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int? result;

  @override
  void initState() {
    super.initState();
    result = addNumbers(10, 5);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("FFI Example")),
        body: Center(child: Text("Result = ${result ?? "loading"}")),
      ),
    );
  }
}
