import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lab_1/welcome_screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  late Animation<double> _scale;
  late Animation<Offset> _slideUp;
  late Animation<Offset> _slideLeft;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4500),
    );

    _scale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(
          0.0,
          0.35,
          curve: Curves.easeOutCubic,
        ),
      ),
    );

    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.6),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(
          0.0,
          0.35,
          curve: Curves.easeOutCubic,
        ),
      ),
    );

    _slideLeft = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(-1.2, 0),
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(
          0.68,
          0.95,
          curve: Curves.easeInOutCubic,
        ),
      ),
    );

    _fade = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(
          0.65,
          0.9,
          curve: Curves.easeOut,
        ),
      ),
    );

    _controller.forward();

    Timer(const Duration(milliseconds: 4500), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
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
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/background_1.png',
            fit: BoxFit.cover,
          ),
          Center(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slideLeft,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    SlideTransition(
                      position: _slideUp,
                      child: ScaleTransition(
                        scale: _scale,
                        child: Image.asset(
                          'assets/images/app_icon.png',
                          width: 160,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    SlideTransition(
                      position: _slideUp,
                      child: const Text(
                        'SereMind',
                        style: TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          fontFamily: 'cursive',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

