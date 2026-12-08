// import 'package:animations_full_course/examples/rotation/animation_rotate_screen.dart';
// import 'package:animations_full_course/examples/opacity/animated_opacity_widget.dart';
// import 'package:animations_full_course/examples/opacity/fade_transition_eidget.dart';
// import 'package:animations_full_course/examples/slide/animated_slide_widget.dart';
// import 'package:animations_full_course/examples/positioned/animated_positioned_widget.dart';
// import 'package:animations_full_course/examples/position_direction/animated_pposition_direction_widget.dart';
import 'package:animations_full_course/examples/position_direction/position_transiction_directional_widget.dart';
// import 'package:animations_full_course/examples/positioned/positioned_transition_widget.dart';
// import 'package:animations_full_course/examples/slide/slide_transition_widget.dart';
// import 'package:animations_full_course/examples/text_style/animated_default_text_style_wiget.dart';
// import 'package:animations_full_course/examples/text_style/default_text_style_transition_widget.dart';
// import 'package:animations_full_course/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animation',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.blue)),
      debugShowCheckedModeBanner: false,
      home: PositionTransictionDirectionalWidget(),
    );
  }
}
