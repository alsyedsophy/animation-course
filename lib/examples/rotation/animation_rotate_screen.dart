import 'package:flutter/material.dart';

class AnimationRotateScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AnimationRotateScreen> createState() => _AnimationRotateScreenState();
}

class _AnimationRotateScreenState extends State<AnimationRotateScreen> {
  double _turn = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animation Rotation"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            AnimatedRotation(
              alignment: Alignment.topCenter,
              turns: _turn,
              duration: Duration(seconds: 1),
              child: FlutterLogo(size: 120),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    _turn--;
                    setState(() {});
                  },
                  icon: Icon(Icons.rotate_left, size: 60),
                ),
                IconButton(
                  onPressed: () {
                    _turn++;
                    setState(() {});
                  },
                  icon: Icon(Icons.rotate_right, size: 60),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
