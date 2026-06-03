import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  return runApp(MaterialApp(
    home: Scaffold(
        backgroundColor: Colors.blue,
        appBar: AppBar(
          title: Column(
            children: [
              const Text(
                "Magic 8 Ball",
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.white,
                ),
              ),
              SizedBox(
                height: 20,
                width: 100,
                child: Divider(
                  color: Colors.blue[100],
                ),
              ),
            ],
          ),
          centerTitle: true,
          elevation: 4,
          shadowColor: Colors.blue,
          backgroundColor: Colors.blue,
        ),
        body: MagicPage()),
  ));
}

class MagicPage extends StatefulWidget {
  const MagicPage({super.key});

  @override
  State<MagicPage> createState() => _State();
}

class _State extends State<MagicPage> {
  int number = 1;
  void changeBall() {
    setState(() {
      number = Random().nextInt(5) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          Expanded(
            child: TextButton(
                onPressed: () {
                  changeBall();
                },
                child: Image(
                  image: AssetImage('images/ball$number.png'),
                )),
          )
        ],
      ),
    );
  }
}
