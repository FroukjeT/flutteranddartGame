import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'LevelScreen.dart';

class StartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1200),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Welcome to the game!", textAlign: TextAlign.center, style: TextStyle(fontSize: 48, color: Colors.white)),
              Padding(
                padding: EdgeInsets.all(16),
              ),
              ElevatedButton(
                child: Text(
                  "Start",
                  style: TextStyle(fontSize: 24),
                ),
                onPressed: () => Get.to(() => LevelScreen()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}