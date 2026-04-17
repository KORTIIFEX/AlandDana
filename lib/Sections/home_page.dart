import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:math' as math;

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.t, required this.lang});
  final String Function(String) t;
  final String lang;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Size size = MediaQuery.of(context).size;
    final double screenWidth = size.width;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF030712) : Colors.white,
        ),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Stack(
            alignment: Alignment.center,
            children: [
              _buildBackgroundGrid(isDark),

              Positioned(
                top: 100,
                left: 0,
                child: Opacity(
                  opacity: 0.03,
                  child:
                  Text(
                    "DEVELOPER",
                    style: TextStyle(
                      fontSize: (screenWidth * 0.15).clamp(
                        80,
                        180,
                      ),
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),

              _buildDecorOrb(
                const Alignment(-1.2, -0.8),
                Colors.blue.withOpacity(0.15),
                screenWidth * 0.4,
              ),
              _buildDecorOrb(
                const Alignment(1.2, 0.8),
                Colors.purple.withOpacity(0.15),
                screenWidth * 0.5,
              ),

              LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 40,
                          horizontal: 20,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildAnimatedProfile(isDark, screenWidth),

                            const SizedBox(height: 40),

                            _buildMainGlassCard(isDark, screenWidth),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

              if (screenWidth > 600) _buildSideStatus(isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundGrid(bool isDark) {
    return Opacity(
      opacity: isDark ? 0.1 : 0.05,
      child: CustomPaint(
        size: Size.infinite,
        painter: GridPainter(color: isDark ? Colors.blue : Colors.grey),
      ),
    );
  }

  Widget _buildAnimatedProfile(bool isDark, double screenWidth) {
    double radius = (screenWidth * 0.1).clamp(60.0, 85.0);
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.blue.withOpacity(0.2), width: 1),
      ),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.4),
              blurRadius: 50,
              spreadRadius: 2,
            ),
          ],
          gradient: const LinearGradient(
            colors: [Colors.blue, Colors.cyan, Colors.purple],
          ),
        ),
        child: CircleAvatar(
          radius: radius,
          backgroundColor: Colors.white,
          backgroundImage: const AssetImage('assets/images/profile.jpg'),
        ),
      ),
    );
  }

  Widget _buildMainGlassCard(bool isDark, double screenWidth) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(40),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600),
          width: screenWidth * 0.9,
          padding: EdgeInsets.all(screenWidth < 600 ? 25 : 40),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withOpacity(0.03)
                : Colors.black.withOpacity(0.02),
            borderRadius: BorderRadius.circular(40),
            border: Border.all(
              color: Colors.white.withOpacity(0.1),
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Text(
                widget.t('name'),
                style: TextStyle(
                  fontSize: (screenWidth * 0.08).clamp(
                    28.0,
                    54.0,
                  ),
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                  foreground: Paint()
                    ..shader = const LinearGradient(
                      colors: [Colors.blue, Colors.cyan, Colors.purple],
                    ).createShader(const Rect.fromLTWH(0, 0, 300, 70)),
                ),
              ),
              const SizedBox(height: 15),
              Text(
                widget.t('homebio'),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: screenWidth < 600 ? 14 : 16,
                  height: 1.5,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 30),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  _buildTag(widget.t('Flutter'), Colors.blue),
                  _buildTag(widget.t('Python'), Colors.greenAccent),
                  _buildTag(widget.t('Dart'), Colors.limeAccent),
                  _buildTag(widget.t('Kotlin'), Colors.orange),
                  _buildTag(widget.t('Java'), Colors.redAccent),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSideStatus(bool isDark) {
    return Positioned(
      right: 40,
      child: Column(
        children: [
          _rotatedText(widget.t('scroll'), isDark),
          const SizedBox(height: 20),
          Container(width: 1, height: 100, color: Colors.blue.withOpacity(0.5)),
        ],
      ),
    );
  }

  Widget _rotatedText(String text, bool isDark) {
    return RotatedBox(
      quarterTurns: 1,
      child: Text(
        text,
        style: TextStyle(
          letterSpacing: 5,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white38 : Colors.black38,
        ),
      ),
    );
  }

  Widget _buildDecorOrb(Alignment alignment, Color color, double size) {
    return Align(
      alignment: alignment,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      ),
    );
  }
}

class GridPainter extends CustomPainter {
  final Color color;
  GridPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = color.withOpacity(0.1)
      ..strokeWidth = 0.5;

    for (var i = 0; i < size.width; i += 40) {
      canvas.drawLine(
        Offset(i.toDouble(), 0),
        Offset(i.toDouble(), size.height),
        paint,
      );
    }
    for (var i = 0; i < size.height; i += 40) {
      canvas.drawLine(
        Offset(0, i.toDouble()),
        Offset(size.width, i.toDouble()),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
