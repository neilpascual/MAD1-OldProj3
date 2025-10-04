import 'package:flutter/material.dart';
import 'package:pascual_assignment_4/screens/my_bio.dart';

void main() {
  runApp(MyBio());
}

class MyBio extends StatelessWidget {
  const MyBio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: myBiography(),
    );
  }
}
