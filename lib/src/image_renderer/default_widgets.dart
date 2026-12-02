// Default placeholder and error widgets shared by every platform renderer.
// They use only the Flutter widgets layer, so they work with any design system
// (Material, Cupertino, material_ui or none) on native, web and WASM.

import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Neutral loading widget: a flat box tinted from the ambient icon colour, so
/// it follows light and dark themes without depending on a design library.
///
/// It is deliberately static. A box needs no animation, which keeps long lists
/// of images cheap while they load.
Widget buildDefaultPlaceholder(BuildContext context) {
  return ColoredBox(
    color: _ambientColor(context).withValues(alpha: 0.12),
    child: const Center(),
  );
}

/// Error icon sized to the available box, never larger than 48 logical pixels.
Widget buildDefaultError(double width, double height) {
  final double side = math.min(width, height);
  final double iconSize = (side * 0.4).clamp(16.0, 48.0).toDouble();
  return Center(child: _DefaultErrorIcon(size: iconSize));
}

/// The colour that icons and text use at this point of the tree.
Color _ambientColor(BuildContext context) {
  return IconTheme.of(context).color ?? const Color(0xFF808080);
}

/// A "picture unavailable" glyph: a rounded frame crossed by a slash.
class _DefaultErrorIcon extends StatelessWidget {
  const _DefaultErrorIcon({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _NoImagePainter(_ambientColor(context).withValues(alpha: 0.6)),
      ),
    );
  }
}

class _NoImagePainter extends CustomPainter {
  const _NoImagePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final double side = size.shortestSide;
    final double stroke = side / 12;
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    final Rect frame = (Offset.zero & size).deflate(stroke);
    canvas.drawRRect(
      RRect.fromRectAndRadius(frame, Radius.circular(side * 0.12)),
      paint,
    );
    canvas.drawLine(
      frame.topLeft + Offset(side * 0.12, side * 0.12),
      frame.bottomRight - Offset(side * 0.12, side * 0.12),
      paint,
    );
  }

  @override
  bool shouldRepaint(_NoImagePainter oldDelegate) => oldDelegate.color != color;
}
