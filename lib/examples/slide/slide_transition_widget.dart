import 'package:flutter/material.dart';

class SlideTransitionWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<SlideTransitionWidget> createState() => _SlideTransitionWidgetState();
}

class _SlideTransitionWidgetState extends State<SlideTransitionWidget>
    with SingleTickerProviderStateMixin {
  late final Animation<Offset> _animation;
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    _animation = Tween<Offset>(
      begin: Offset(0, 0),
      end: Offset(0.5, -0.5),
    ).animate(_animationController);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Slide Transition Animation"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          children: [
            Spacer(),

            SlideTransition(
              position: _animation,
              child: Container(
                width: 200,
                height: 100,
                color: Colors.blueAccent,
              ),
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
