import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class MeshBackground extends StatelessWidget {
  final Widget child;
  const MeshBackground({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        // Solid base color
        Container(
          color: isDark ? const Color(0xFF09090B) : const Color(0xFFF3F5F8),
        ),
        // Glowing Orb 1 (Top Left)
        Positioned(
          top: -50,
          left: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: (isDark ? Colors.deepPurpleAccent : const Color(0xFFB5B2FF)).withOpacity(0.6),
                  blurRadius: 120,
                  spreadRadius: 40,
                )
              ],
            ),
          ).animate(onPlay: (controller) => controller.repeat(reverse: true))
              .scaleXY(end: 1.2, duration: 4.seconds, curve: Curves.easeInOut)
              .moveX(end: 50, duration: 6.seconds),
        ),
        // Glowing Orb 2 (Bottom Right)
        Positioned(
          bottom: -50,
          right: -50,
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: (isDark ? Colors.blueAccent : const Color(0xFFFFB2E6)).withOpacity(0.5),
                  blurRadius: 100,
                  spreadRadius: 30,
                )
              ],
            ),
          ).animate(onPlay: (controller) => controller.repeat(reverse: true))
              .scaleXY(end: 1.3, duration: 5.seconds, curve: Curves.easeInOut)
              .moveY(end: -50, duration: 7.seconds),
        ),
        // Content on top
        child,
      ],
    );
  }
}