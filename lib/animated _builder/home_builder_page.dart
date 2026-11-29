import 'package:flutter/material.dart';

class HomeBuilderPage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeBuilderPage> createState() => _HomeBuilderPageState();
}

class _HomeBuilderPageState extends State<HomeBuilderPage>
    with SingleTickerProviderStateMixin {
  late final Animation<Color?> _animation;
  late final AnimationController _animationController;

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    _animation = ColorTween(
      begin: Colors.blueAccent,
      end: Colors.greenAccent,
    ).animate(_animationController);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animated Builder"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20),
            _container(),
            Spacer(),
            _controllerButtons(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _container() {
    return AnimatedBuilder(
      animation: _animation,
      child: _columnChild(),
      builder: (context, child) => Container(
        height: 250,
        width: 250,
        color: _animation.value,
        child: child,
      ),
    );
  }

  Column _columnChild() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text(
          "Animated",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        Text(
          "Builder",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        Text(
          "Widget",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
      ],
    );
  }

  Widget _controllerButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        ElevatedButton(
          onPressed: () {
            _animationController.forward();
          },
          child: Text("Start"),
        ),
        ElevatedButton(
          onPressed: () {
            _animationController.reverse();
          },
          child: Text("Revers"),
        ),
        
        ElevatedButton(
          onPressed: () {
            _animationController.stop();
          },
          child: Text("Stop"),
        ),
      ],
    );
  }
}
