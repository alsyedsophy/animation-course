import 'package:flutter/material.dart';

class FadeTransitionEidget extends StatefulWidget {
  const new({super.key});

  @override
  State<FadeTransitionEidget> createState() => _FadeTransitionEidgetState();
}

class _FadeTransitionEidgetState extends State<FadeTransitionEidget>
    with SingleTickerProviderStateMixin {
  late final Animation<double> _animation;
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
      reverseDuration: Duration(seconds: 1),
    );
    _animation = Tween<double>(begin: 1, end: 0).animate(_animationController);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Fade Transition"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            FadeTransition(opacity: _animation,
            
             child: FlutterLogo(size: 120)),

            ElevatedButton(
              onPressed: () {
                _animationController.value == 0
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
