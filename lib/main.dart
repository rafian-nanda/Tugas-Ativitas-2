import 'package:flutter/material.dart';
import 'director_page.dart';

void main() {
  runApp(const CineframeApp());
}

class CineframeApp extends StatelessWidget {
  const CineframeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cineframe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const Color black = Color(0xFF1A1A1A);
  static const Color darkGray = Color(0xFF333333);
  static const Color mediumGray = Color(0xFF666666);
  static const Color lightGray = Color(0xFFE0E0E0);
  static const Color bgGray = Color(0xFFF5F5F5);

  static const double mobileBreakpoint = 600;
  static const double desktopBreakpoint = 900;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGray,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final bool isMobile = width < mobileBreakpoint;
            final bool isDesktop = width >= desktopBreakpoint;

            final double cardMaxWidth = isDesktop ? 420 : (isMobile ? width : 480);
            final double horizontalPadding = isMobile ? 20 : 32;
            final double illustrationSize = isMobile ? 180 : 200;
            final double titleSize = isMobile ? 20 : 22;
            final double nameSize = isMobile ? 22 : 24;

            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: 24,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: cardMaxWidth),
                  child: _buildCard(
                    context,
                    isMobile: isMobile,
                    isDesktop: isDesktop,
                    illustrationSize: illustrationSize,
                    titleSize: titleSize,
                    nameSize: nameSize,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required bool isMobile,
    required bool isDesktop,
    required double illustrationSize,
    required double titleSize,
    required double nameSize,
  }) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        isMobile ? 24 : 32,
        isMobile ? 36 : 44,
        isMobile ? 24 : 32,
        isMobile ? 32 : 36,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDesktop ? 0.08 : 0.05),
            blurRadius: isDesktop ? 30 : 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Welcome to',
            style: TextStyle(
              fontSize: 15,
              color: mediumGray,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Praktikum PAB 2023',
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w600,
              color: black,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: lightGray,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '1462300064',
              style: TextStyle(
                fontSize: 14,
                color: darkGray,
                letterSpacing: 1.2,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ),
          SizedBox(height: isMobile ? 28 : 32),

          Container(
            width: illustrationSize,
            height: illustrationSize,
            decoration: const BoxDecoration(
              color: bgGray,
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Image.asset(
                  'assets/images/student.jpeg',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_outlined,
                            size: 48,
                            color: darkGray,
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Letakkan gambar di\nassets/images/student.png',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              color: mediumGray,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          SizedBox(height: isMobile ? 24 : 28),

          Text(
            'Rafian Nanda Putra',
            style: TextStyle(
              fontSize: nameSize,
              fontWeight: FontWeight.w600,
              color: black,
            ),
          ),
          SizedBox(height: isMobile ? 32 : 36),

          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: SizedBox(
              width: isMobile ? double.infinity : 180,
              height: isMobile ? 54 : 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DirectorPage(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: black,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ).copyWith(
                  overlayColor: WidgetStateProperty.resolveWith<Color?>(
                    (states) {
                      if (states.contains(WidgetState.hovered)) {
                        return Colors.white.withValues(alpha: 0.1);
                      }
                      if (states.contains(WidgetState.pressed)) {
                        return Colors.white.withValues(alpha: 0.2);
                      }
                      return null;
                    },
                  ),
                ),
                child: const Text(
                  'Masuk',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
