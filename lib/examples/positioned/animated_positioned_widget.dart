import 'package:flutter/material.dart';

class AnimatedPositionedWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<AnimatedPositionedWidget> createState() =>
      _AnimatedPositionedWidgetState();
}

class _AnimatedPositionedWidgetState extends State<AnimatedPositionedWidget> {
  bool _flag = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animated Positioned"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  AnimatedPositioned(
                    duration: Duration(seconds: 1),
                    curve: Curves.fastOutSlowIn,
                    height: _flag ? 50 : 200,
                    width: _flag ? 200 : 50,
                    top: _flag ? 0 : 100,
                    right: _flag ? 100 : 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                _flag = !_flag;
                setState(() {});
              },
              child: Text("Animated"),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
