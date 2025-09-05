import 'package:flutter/material.dart';
import 'package:myapp/homepage.dart';

void main()
{
  runApp(MyHome());
}

class MyHome extends StatelessWidget{
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "To - do App",
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}