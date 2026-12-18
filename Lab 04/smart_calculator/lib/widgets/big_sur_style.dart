import 'package:material_ui/material_ui.dart';

class BigSurColors {
  static const accentBlue = Color(0xFF1991FF);
  static const deepBlue = Color(0xFF005DB2);
  static const lightBgTop = Color(0xFFF6FAFF);
  static const lightBgBottom = Color(0xFFCFE4FC);
  static const darkBgTop = Color(0xFF17191D);
  static const darkBgBottom = Color(0xFF0F1115);
}

class BigSurBackground extends StatelessWidget {
  const BigSurBackground({
    super.key,
    required this.isDark,
    required this.child,
  });

  final bool isDark;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? const [BigSurColors.darkBgTop, BigSurColors.darkBgBottom]
              : const [BigSurColors.lightBgTop, BigSurColors.lightBgBottom],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: -120,
            right: -100,
            child: IgnorePointer(
              child: Container(
                width: 340,
                height: 340,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      BigSurColors.accentBlue.withValues(
                        alpha: isDark ? 0.22 : 0.14,
                      ),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.isDark,
    required this.child,
    this.borderRadius = 20,
    this.padding,
  });

  final bool isDark;
  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final bgColor = isDark
        ? const Color(0xFF232730).withValues(alpha: 0.78)
        : Colors.white.withValues(alpha: 0.70);
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.10)
        : Colors.white.withValues(alpha: 0.90);

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: child,
    );
  }
}
