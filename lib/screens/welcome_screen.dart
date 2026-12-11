import 'package:flutter/material.dart';

import '../login/login.dart';
import '../widgets/zenvolt_logo.dart';
import 'main_shell.dart';
import 'register.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const Color gold = Color(0xFFF5C842);
  static const Color charcoal = Color(0xFF292638);
  static const Color cream = Color(0xFFF5F2E8);
  static const Color lavender = Color(0xFFB9A0CE);
  static const Color coral = Color(0xFFE94B55);
  static const Color muted = Color(0xFF77727F);
  static const Color border = Color(0xFFE8E3D8);

  // Open Login Screen
  void openLogin(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  // Open Register Screen
  void openRegister(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RegisterScreen(
          onRegisterSuccess: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const MainShell()),
              (route) => false,
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),

            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(25, 25, 25, 20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,

                children: [
                  // ZenVolt Branding
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      const ZenVoltLogo(size: 38),

                      const SizedBox(width: 10),

                      const Text(
                        'ZenVolt',

                        style: TextStyle(
                          color: charcoal,
                          fontSize: 25,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Energy Illustration
                  energyIllustration(),

                  const SizedBox(height: 25),

                  // Welcome Heading
                  const Text(
                    'Take Control of\nYour Energy',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: charcoal,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Description
                  const Text(
                    'Predict your electricity bills, '
                    'understand your consumption and '
                    'discover smarter ways to save energy.',

                    textAlign: TextAlign.center,

                    style: TextStyle(color: muted, fontSize: 14, height: 1.6),
                  ),

                  const SizedBox(height: 28),

                  // Feature 1
                  featureItem(
                    icon: Icons.insights_rounded,
                    title: 'Predict Electricity Bills',
                    description: 'Plan your upcoming expenses.',
                  ),

                  const SizedBox(height: 16),

                  // Feature 2
                  featureItem(
                    icon: Icons.bolt_rounded,
                    title: 'Monitor Energy Usage',
                    description: 'Understand your consumption.',
                  ),

                  const SizedBox(height: 16),

                  // Feature 3
                  featureItem(
                    icon: Icons.savings_outlined,
                    title: 'Save More Every Month',
                    description: 'Discover energy-saving tips.',
                  ),

                  const SizedBox(height: 30),

                  // Get Started Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: FilledButton(
                      onPressed: () {
                        openRegister(context);
                      },

                      style: FilledButton.styleFrom(
                        backgroundColor: gold,
                        foregroundColor: charcoal,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),

                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Text(
                            'Get Started',

                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(width: 10),

                          Icon(Icons.arrow_forward_rounded, size: 20),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Existing Account Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: OutlinedButton(
                      onPressed: () {
                        openLogin(context);
                      },

                      style: OutlinedButton.styleFrom(
                        foregroundColor: charcoal,

                        side: const BorderSide(color: gold, width: 1.5),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),

                      child: const Text(
                        'I already have an account',

                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Footer
                  const Text(
                    'PREDICT  •  MONITOR  •  SAVE',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: muted,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // ENERGY ILLUSTRATION
  // ==========================================

  Widget energyIllustration() {
    return SizedBox(
      height: 210,
      width: double.infinity,

      child: CustomPaint(painter: WelcomeIllustrationPainter()),
    );
  }

  // ==========================================
  // FEATURE ITEMS
  // ==========================================

  Widget featureItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,

          decoration: BoxDecoration(
            color: lavender.withValues(alpha: 0.25),

            borderRadius: BorderRadius.circular(13),
          ),

          child: Icon(icon, color: charcoal, size: 24),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                title,

                style: const TextStyle(
                  color: charcoal,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                description,

                style: const TextStyle(color: muted, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ==============================================
// CUSTOM ENERGY ILLUSTRATION
// ==============================================

class WelcomeIllustrationPainter extends CustomPainter {
  static const Color gold = Color(0xFFF5C842);
  static const Color charcoal = Color(0xFF292638);
  static const Color lavender = Color(0xFFB9A0CE);
  static const Color coral = Color(0xFFE94B55);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();

    // Responsive illustration
    final double scale = size.width / 300 < size.height / 210
        ? size.width / 300
        : size.height / 210;

    canvas.translate(
      (size.width - 300 * scale) / 2,
      (size.height - 210 * scale) / 2,
    );

    canvas.scale(scale);

    // Background circles
    canvas.drawCircle(
      const Offset(150, 105),
      100,
      Paint()..color = gold.withValues(alpha: 0.10),
    );

    canvas.drawCircle(
      const Offset(150, 105),
      78,
      Paint()..color = gold.withValues(alpha: 0.15),
    );

    // Ground shadow
    canvas.drawOval(
      const Rect.fromLTWH(60, 183, 180, 12),
      Paint()..color = charcoal.withValues(alpha: 0.07),
    );

    // Electricity meter body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(94, 28, 112, 155),
        const Radius.circular(22),
      ),

      Paint()..color = charcoal,
    );

    // Meter display
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(106, 40, 88, 125),
        const Radius.circular(13),
      ),

      Paint()..color = const Color(0xFFFFF9E9),
    );

    // Meter dial
    final Paint dialPaint = Paint()
      ..color = lavender
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: const Offset(150, 89), radius: 29),
      3.14,
      3.14,
      false,
      dialPaint,
    );

    // Dial needle
    canvas.drawLine(
      const Offset(150, 89),
      const Offset(169, 70),

      Paint()
        ..color = charcoal
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawCircle(const Offset(150, 89), 4, Paint()..color = charcoal);

    // Lightning bolt
    final Path bolt = Path()
      ..moveTo(155, 104)
      ..lineTo(134, 133)
      ..lineTo(149, 133)
      ..lineTo(143, 155)
      ..lineTo(166, 123)
      ..lineTo(151, 123)
      ..close();

    canvas.drawPath(bolt, Paint()..color = gold);

    // Meter indicator
    canvas.drawCircle(const Offset(150, 174), 3, Paint()..color = coral);

    // Floating chart card
    final RRect chartCard = RRect.fromRectAndRadius(
      const Rect.fromLTWH(15, 49, 84, 58),
      const Radius.circular(13),
    );

    canvas.drawRRect(chartCard, Paint()..color = Colors.white);

    canvas.drawRRect(
      chartCard,

      Paint()
        ..color = const Color(0xFFE8E3D8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    // Chart line
    final Path chartLine = Path()
      ..moveTo(28, 92)
      ..lineTo(42, 79)
      ..lineTo(55, 85)
      ..lineTo(69, 70)
      ..lineTo(85, 61);

    canvas.drawPath(
      chartLine,

      Paint()
        ..color = lavender
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.drawCircle(const Offset(85, 61), 4, Paint()..color = lavender);

    // Floating savings card
    final RRect savingsCard = RRect.fromRectAndRadius(
      const Rect.fromLTWH(198, 115, 91, 55),
      const Radius.circular(12),
    );

    canvas.drawRRect(savingsCard, Paint()..color = const Color(0xFFFFF0BF));

    canvas.drawRRect(
      savingsCard,

      Paint()
        ..color = gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    drawText(
      canvas,
      'SAVE ENERGY',
      const Offset(243.5, 128),
      9,
      charcoal,
      FontWeight.w500,
    );

    drawText(
      canvas,
      '₹ ↓',
      const Offset(243.5, 149),
      20,
      charcoal,
      FontWeight.bold,
    );

    // Small decorative lightning bolt
    final Path smallBolt = Path()
      ..moveTo(237, 20)
      ..lineTo(222, 42)
      ..lineTo(234, 42)
      ..lineTo(229, 57)
      ..lineTo(248, 34)
      ..lineTo(236, 34)
      ..close();

    canvas.drawPath(smallBolt, Paint()..color = gold);

    // Decorative dots
    canvas.drawCircle(const Offset(55, 143), 5, Paint()..color = lavender);

    canvas.drawCircle(const Offset(264, 85), 4, Paint()..color = coral);

    canvas.drawCircle(const Offset(65, 24), 3, Paint()..color = gold);

    canvas.restore();
  }

  // Draw illustration text
  void drawText(
    Canvas canvas,
    String text,
    Offset position,
    double fontSize,
    Color color,
    FontWeight fontWeight,
  ) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: text,

        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: fontWeight,
        ),
      ),

      textDirection: TextDirection.ltr,
    );

    textPainter.layout();

    textPainter.paint(
      canvas,
      Offset(
        position.dx - textPainter.width / 2,
        position.dy - textPainter.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant WelcomeIllustrationPainter oldDelegate) {
    return false;
  }
}
