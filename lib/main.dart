import 'package:flutter/material.dart';

void main() {
  runApp(const LunariApp());
}

class LunariApp extends StatelessWidget {
  const LunariApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LunariSplashScreen(),
    );
  }
}

class LunariSplashScreen extends StatefulWidget {
  const LunariSplashScreen({Key? key}) : super(key: key);

  @override
  State<LunariSplashScreen> createState() => _LunariSplashScreenState();
}

class _LunariSplashScreenState extends State<LunariSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFF7EB3),
              Color(0xFFFF6FA3),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Status bar area
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '9:41',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.signal_cellular_alt, color: Colors.white, size: 18),
                        const SizedBox(width: 4),
                        Icon(Icons.wifi, color: Colors.white, size: 18),
                        const SizedBox(width: 4),
                        Icon(Icons.battery_full, color: Colors.white, size: 18),
                      ],
                    ),
                  ],
                ),
              ),

              // Main content
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: CustomPaint(
                          size: const Size(80, 80),
                          painter: LunariLogoPainter(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // App name
                    const Text(
                      'Lunari',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),

              // Loading indicator
              Padding(
                padding: const EdgeInsets.only(bottom: 60),
                child: RotationTransition(
                  turns: _rotationAnimation,
                  child: CustomPaint(
                    size: const Size(50, 50),
                    painter: LoadingIndicatorPainter(),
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

class LunariLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFF7EB3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2.5;

    // Draw circular arrow (incomplete circle)
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(
      rect,
      -3.14 / 2, // Start from top
      3.14 * 1.6, // Draw most of the circle
      false,
      paint,
    );

    // Draw arrow head
    final arrowEndX = center.dx + radius * 0.87;
    final arrowEndY = center.dy - radius * 0.5;

    final path = Path();
    path.moveTo(arrowEndX - 8, arrowEndY - 12);
    path.lineTo(arrowEndX + 5, arrowEndY - 5);
    path.lineTo(arrowEndX - 5, arrowEndY + 8);

    canvas.drawPath(path, paint..style = PaintingStyle.stroke);

    // Draw droplet
    final dropletPaint = Paint()
      ..color = const Color(0xFFFF7EB3)
      ..style = PaintingStyle.fill;

    final dropletPath = Path();
    final dropletX = center.dx;
    final dropletY = center.dy - 5;

    dropletPath.moveTo(dropletX, dropletY - 15);
    dropletPath.quadraticBezierTo(
      dropletX - 10, dropletY - 5,
      dropletX - 10, dropletY + 5,
    );
    dropletPath.quadraticBezierTo(
      dropletX - 10, dropletY + 12,
      dropletX, dropletY + 15,
    );
    dropletPath.quadraticBezierTo(
      dropletX + 10, dropletY + 12,
      dropletX + 10, dropletY + 5,
    );
    dropletPath.quadraticBezierTo(
      dropletX + 10, dropletY - 5,
      dropletX, dropletY - 15,
    );

    canvas.drawPath(dropletPath, dropletPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class LoadingIndicatorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2.5;

    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(
      rect,
      -3.14 / 2,
      3.14 * 1.5,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
