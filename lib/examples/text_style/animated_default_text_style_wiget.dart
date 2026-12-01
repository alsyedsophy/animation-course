import 'package:flutter/material.dart';

class AnimatedDefaultTextStyleWiget extends StatefulWidget {
  const new({super.key});

  @override
  State<AnimatedDefaultTextStyleWiget> createState() =>
      _AnimatedDefaultTextStyleWigetState();
}

class _AnimatedDefaultTextStyleWigetState
    extends State<AnimatedDefaultTextStyleWiget> {
  bool switcher = false;

  TextStyle _textStyle() => switcher
      ? TextStyle(
          color: Colors.blueAccent,
          fontWeight: FontWeight.w600,
          fontSize: 30,
        )
      : TextStyle(color: Colors.red, fontWeight: FontWeight.w800, fontSize: 35);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animation Default Text Style"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          children: [
            Spacer(),
            AnimatedDefaultTextStyle(
              style: _textStyle(),
              duration: Duration(seconds: 1),
              child: Text("Flutter animated"),
            ),

            Spacer(),
            ElevatedButton(
              onPressed: () {
                switcher = !switcher;
                setState(() {});
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: Colors.blueAccent,
              ),
              child: Text("Animate"),
            ),

            Spacer(),
          ],
        ),
      ),
    );
  }
}
