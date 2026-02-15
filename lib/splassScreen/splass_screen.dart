import 'dart:async';
import 'package:flutter/material.dart';
import 'package:tastytrack/loginscreen/login_Screen.dart';
import 'package:tastytrack/signupScreen/Signup_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _scale = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _controller.forward();

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  LoginScreen()),
      );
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
      body: Stack(
        children: [
          // ✅ Premium Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFFF8A00),
                  Color(0xFFFF3D54),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // ✅ Soft Dark Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.18),
                    Colors.transparent,
                    Colors.black.withOpacity(0.12),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // ✅ Premium Blurry / Glow Circles
          Positioned(
            top: -60,
            left: -60,
            child: _glowCircle(size: 180, opacity: 0.18),
          ),
          Positioned(
            bottom: -70,
            right: -50,
            child: _glowCircle(size: 220, opacity: 0.16),
          ),

          // ✅ Center Premium Content
          Center(
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ✅ Glass Card Logo
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.14),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white.withOpacity(0.22)),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 28,
                            offset: Offset(0, 16),
                            color: Color(0x22000000),
                          )
                        ],
                      ),
                      child: Image.asset(
                        "assets/images/img.png",
                        height: 110,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // ✅ App Name
                    const Text(
                      "TastyTrack",
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 1.2,
                        shadows: [
                          Shadow(
                            blurRadius: 14,
                            color: Colors.black38,
                            offset: Offset(0, 8),
                          )
                        ],
                      ),
                    ),

                    const SizedBox(height: 6),

                    // ✅ Tagline
                    Text(
                      "Fast • Fresh • Favourite",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.88),
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // ✅ Premium Loader
                    Container(
                      height: 42,
                      width: 42,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.16),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white.withOpacity(0.22)),
                      ),
                      child: CircularProgressIndicator(
                        strokeWidth: 4,
                        color: Colors.white.withOpacity(0.95),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ✅ Bottom Small Text
          Positioned(
            bottom: 18,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "Powered by TastyTrack",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.75),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _glowCircle({required double size, required double opacity}) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(opacity),
        boxShadow: [
          BoxShadow(
            blurRadius: 60,
            spreadRadius: 18,
            color: Colors.white.withOpacity(opacity),
          )
        ],
      ),
    );
  }
}
