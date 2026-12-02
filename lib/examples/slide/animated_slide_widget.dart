import 'package:flutter/material.dart';

class AnimatedSlideWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<AnimatedSlideWidget> createState() => _AnimatedSlideWidgetState();
}

class _AnimatedSlideWidgetState extends State<AnimatedSlideWidget> {
  bool inOreginal = true;

  Offset _offset() => inOreginal ? Offset(0, 0) : Offset(0.3, -1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animation Slide"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          children: [
            Spacer(),
            AnimatedSlide(
              offset: _offset(),
              duration: Duration(seconds: 1),
              child: Container(
                width: 200,
                height: 100,
                color: Colors.blueAccent,
              ),
            ),

            Spacer(),
            ElevatedButton(
              onPressed: () {
                inOreginal = !inOreginal;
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
