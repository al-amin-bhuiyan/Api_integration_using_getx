import 'package:api_integration/pages/MyHomePage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'API Integration GetX',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyHomePage(title: 'flutter app',),
    );
  }
}
