import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Dicee')),
        backgroundColor: Colors.red,
        body: DiceePage(),
      ),
    ),
  );
}

class DiceePage extends StatefulWidget {
  const DiceePage({super.key});

  @override
  State<DiceePage> createState() => _DiceePageState();
}

class _DiceePageState extends State<DiceePage> {
  var leftRandomNumber = Random().nextInt(6) + 1;
  var rightRandomNumber = Random().nextInt(6) + 1;

  String score = '';

  void changeScore() {
    if (leftRandomNumber == rightRandomNumber) {
      score = 'Draw';
    } else if (rightRandomNumber > leftRandomNumber) {
      score = 'Player Two Wins';
    } else {
      score = 'Player One Wins';
    }
  }

  void changeDiceFace() {
    setState(() {
      leftRandomNumber = Random().nextInt(6) + 1;
      rightRandomNumber = Random().nextInt(6) + 1;
      changeScore();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              score,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // Dice Row
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    TextButton(
                      onPressed: changeDiceFace,
                      child: Image.asset(
                        'assets/images/dice$leftRandomNumber.png',
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Player One",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    TextButton(
                      onPressed: changeDiceFace,
                      child: Image.asset(
                        'assets/images/dice$leftRandomNumber.png',
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Player Two",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
