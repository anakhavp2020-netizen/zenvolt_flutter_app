import 'package:flutter/material.dart';

import '../theme/zenvolt_theme.dart';

class ZenVoltLogo extends StatelessWidget {
  final double size;

  const ZenVoltLogo({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size.square(size), painter: _ZenVoltLogoPainter());
  }
}

class _ZenVoltLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 40.0;
    final center = Offset(20 * s, 20 * s);

    canvas.drawCircle(
      center,
      18 * s,
      Paint()..color = ZenVoltColors.darkCharcoal,
    );

    canvas.drawCircle(
      center,
      18 * s,
      Paint()
        ..color = ZenVoltColors.goldenYellow
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2 * s,
    );

    final meterRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(11 * s, 10 * s, 18 * s, 20 * s),
      Radius.circular(3.5 * s),
    );

    canvas.drawRRect(meterRect, Paint()..color = ZenVoltColors.darkCard);

    canvas.drawRRect(
      meterRect,
      Paint()
        ..color = ZenVoltColors.lavender
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3 * s,
    );

    final arcPath = Path()
      ..moveTo(14.5 * s, 16.5 * s)
      ..quadraticBezierTo(20 * s, 12.2 * s, 25.5 * s, 16.5 * s);

    canvas.drawPath(
      arcPath,
      Paint()
        ..color = ZenVoltColors.lavender
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4 * s
        ..strokeCap = StrokeCap.round,
    );

    final bolt = Path()
      ..moveTo(21 * s, 15 * s)
      ..lineTo(16.5 * s, 21.5 * s)
      ..lineTo(20 * s, 21.5 * s)
      ..lineTo(19 * s, 26.5 * s)
      ..lineTo(24 * s, 19.8 * s)
      ..lineTo(20.3 * s, 19.8 * s)
      ..close();

    canvas.drawPath(bolt, Paint()..color = ZenVoltColors.goldenYellow);

    final orbCenter = Offset(29.5 * s, 11.5 * s);

    canvas.drawCircle(
      orbCenter,
      3.2 * s,
      Paint()..color = ZenVoltColors.coralRed,
    );

    canvas.drawCircle(
      orbCenter,
      3.2 * s,
      Paint()
        ..color = ZenVoltColors.darkCharcoal
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2 * s,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
