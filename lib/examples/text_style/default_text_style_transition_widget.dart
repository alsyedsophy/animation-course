import 'package:flutter/material.dart';

class DefaultTextStyleTransitionWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<DefaultTextStyleTransitionWidget> createState() =>
      _DefaultTextStyleTransitionWidgetState();
}

class _DefaultTextStyleTransitionWidgetState
    extends State<DefaultTextStyleTransitionWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<TextStyle> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
    _animation =
        TextStyleTween(
          begin: TextStyle(
            color: Colors.blueAccent,
            fontWeight: FontWeight.w600,
            fontSize: 30,
          ),
          end: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.w800,
            fontSize: 35,
          ),
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.bounceOut,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Default Text Style Transition "),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          children: [
            Spacer(),
            DefaultTextStyleTransition(
              style: _animation,
              child: Text("Flutter animated"),
            ),

            Spacer(),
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

            Spacer(),
          ],
        ),
      ),
    );
  }
}
