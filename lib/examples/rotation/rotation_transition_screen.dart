import 'package:flutter/material.dart';

class RotationTransitionScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<RotationTransitionScreen> createState() =>
      _RotationTransitionScreenState();
}

class _RotationTransitionScreenState extends State<RotationTransitionScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _turnAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
      reverseDuration: Duration(seconds: 2),
    );
    _turnAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_animationController);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Rotation Transition"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            RotationTransition(
              // alignment: Alignment.topCenter,
              turns: _turnAnimation,
              child: FlutterLogo(size: 120),
            ),

            ElevatedButton(
              onPressed: () {
                _animationController.status == AnimationStatus.dismissed
                    ? _animationController.forward()
                    : _animationController.reverse();
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: Colors.blueAccent,
              ),
              child: Text("Animate"),
            ),
          ],
        ),
      ),
    );
  }
}
