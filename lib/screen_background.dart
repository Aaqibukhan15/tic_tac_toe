import 'package:flutter/material.dart';
import 'dart:math';

class GalaxyScreen extends StatefulWidget {
  @override
  _GalaxyScreenState createState() => _GalaxyScreenState();
}

class _GalaxyScreenState extends State<GalaxyScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Star> stars;

  @override
  void initState() {
    super.initState();
    // Initialize the animation controller
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 20))
      ..repeat();

    // Generate random stars for the galaxy
    stars = List.generate(150, (index) => Star.random());

    _controller.addListener(() {
      setState(() {
        for (var star in stars) {
          star.updatePosition();
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: CustomPaint(
          painter: GalaxyPainter(stars),
          size: Size(double.infinity, double.infinity),
        ),
      ),
    );
  }
}

class Star {
  double x, y;
  double speed, radius;
  double angle;
  Color color;

  Star(this.x, this.y, this.speed, this.radius, this.angle, this.color);

  // Create a star with random position and properties
  factory Star.random() {
    Random random = Random();
    double x = random.nextDouble() * 800;
    double y = random.nextDouble() * 800;
    double speed = random.nextDouble() * 2 + 0.5;
    double radius = random.nextDouble() * 2 + 1;
    double angle = random.nextDouble() * 2 * pi;
    Color color = Colors.white.withOpacity(random.nextDouble());
    return Star(x, y, speed, radius, angle, color);
  }

  // Update the position of the star
  void updatePosition() {
    x += cos(angle) * speed;
    y += sin(angle) * speed;

    // Wrap around the screen edges for infinite movement
    if (x < 0) x += 800;
    if (y < 0) y += 800;
    if (x > 800) x -= 800;
    if (y > 800) y -= 800;
  }
}

class GalaxyPainter extends CustomPainter {
  final List<Star> stars;

  GalaxyPainter(this.stars);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();

    for (var star in stars) {
      paint.color = star.color;
      canvas.drawCircle(Offset(star.x, star.y), star.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}