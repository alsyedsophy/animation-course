import 'package:flutter/material.dart';

class AnimatedPpositionDirectionWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<AnimatedPpositionDirectionWidget> createState() =>
      _AnimatedPpositionDirectionWidgetState();
}

class _AnimatedPpositionDirectionWidgetState extends State<AnimatedPpositionDirectionWidget> {
  bool _flag = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animated Positioned Direction"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  AnimatedPositionedDirectional(
                    duration: Duration(seconds: 1),
                    curve: Curves.fastOutSlowIn,
                    height: _flag ? 50 : 200,
                    width: _flag ? 200 : 50,
                    top: _flag ? 0 : 100,
                    start: _flag ? 100 : 0,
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
