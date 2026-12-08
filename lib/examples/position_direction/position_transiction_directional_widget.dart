import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

class PositionTransictionDirectionalWidget extends StatefulWidget {
  const PositionTransictionDirectionalWidget({super.key});

  @override
  State<PositionTransictionDirectionalWidget> createState() =>
      _PositionTransictionDirectionalWidgetState();
}

class _PositionTransictionDirectionalWidgetState extends State<PositionTransictionDirectionalWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
      reverseDuration: Duration(seconds: 1),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.fastOutSlowIn,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Positioned Transition Directional"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  AnimatedBuilder(
                    animation: _animation,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    builder: (context, child) => PositionedDirectional(
                      height: lerpDouble(50, 200, _animation.value),
                      width: lerpDouble(200, 50, _animation.value),
                      top: lerpDouble(0, 100, _animation.value),
                      start: lerpDouble(100, 0, _animation.value),
                      child: child!,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                _animationController.value == 0
                    ? _animationController.forward()
                    : _animationController.reverse();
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
