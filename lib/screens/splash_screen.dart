import 'dart:async';

import 'package:flutter/material.dart';

import '../widgets/zenvolt_logo.dart';
import 'welcome_screen.dart';

class ZenVoltSplashScreen extends StatefulWidget {
  final Duration duration;

  const ZenVoltSplashScreen({
    super.key,
    this.duration = const Duration(seconds: 3),
  });

  @override
  State<ZenVoltSplashScreen> createState() => _ZenVoltSplashScreenState();
}

class _ZenVoltSplashScreenState extends State<ZenVoltSplashScreen>
    with SingleTickerProviderStateMixin {
  static const Color gold = Color(0xFFF5C842);
  static const Color charcoal = Color(0xFF292638);
  static const Color cream = Color(0xFFF5F2E8);
  static const Color muted = Color(0xFF77727F);

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _animationController.forward();

    // Open Welcome screen after splash duration
    _timer = Timer(widget.duration, openWelcome);
  }

  void openWelcome() {
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const WelcomeScreen()),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,

      body: SafeArea(
        child: SizedBox(
          width: double.infinity,

          child: Stack(
            children: [
              // Main splash content
              Center(
                child: FadeTransition(
                  opacity: _fadeAnimation,

                  child: Column(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      // Animated ZenVolt Logo
                      ScaleTransition(
                        scale: _scaleAnimation,

                        child: Container(
                          width: 145,
                          height: 145,

                          decoration: BoxDecoration(
                            color: gold.withValues(alpha: 0.12),

                            shape: BoxShape.circle,

                            boxShadow: [
                              BoxShadow(
                                color: gold.withValues(alpha: 0.20),
                                blurRadius: 45,
                                spreadRadius: 8,
                              ),
                            ],
                          ),

                          child: const Center(child: ZenVoltLogo(size: 110)),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Application Name
                      const Text(
                        'ZenVolt',

                        style: TextStyle(
                          color: charcoal,
                          fontSize: 42,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Application description
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30),

                        child: Text(
                          'Smart Electricity Prediction\n'
                          '& Energy Management',

                          textAlign: TextAlign.center,

                          style: TextStyle(
                            color: muted,
                            fontSize: 14,
                            height: 1.6,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Decorative line
                      Container(
                        width: 45,
                        height: 3,

                        decoration: BoxDecoration(
                          color: gold,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom loading section
              Positioned(
                bottom: 45,
                left: 0,
                right: 0,

                child: FadeTransition(
                  opacity: _fadeAnimation,

                  child: Column(
                    children: [
                      // Loading indicator
                      SizedBox(
                        width: 100,
                        height: 4,

                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),

                          child: LinearProgressIndicator(
                            backgroundColor: gold.withValues(alpha: 0.18),

                            valueColor: const AlwaysStoppedAnimation<Color>(
                              gold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'Initializing ZenVolt...',

                        style: TextStyle(
                          color: muted,
                          fontSize: 11,
                          letterSpacing: 0.5,
                        ),
                      ),

                      const SizedBox(height: 30),

                      const Text(
                        'PREDICT  •  MONITOR  •  SAVE',

                        style: TextStyle(
                          color: charcoal,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 2,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Powered by Smart Energy AI',

                        style: TextStyle(color: muted, fontSize: 10),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
