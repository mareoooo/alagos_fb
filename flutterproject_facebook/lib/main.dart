import 'package:flutter/material.dart';
import 'package:flutterproject_facebook/page/maincustom.dart';
import 'package:flutterproject_facebook/page/notification.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'facebook',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 76, 160, 255)),
        useMaterial3: true,
      ),
      home: NotificationPage(),
    );
  }
}
