import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Animated AI logo / brand widget used on splash and auth screens
class AppLogo extends StatefulWidget {
  final double size;
  final bool animate;

  const AppLogo({super.key, this.size = 80, this.animate = true});

  @override
  State<AppLogo> createState() => _AppLogoState();
}

class _AppLogoState extends State<AppLogo> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _pulse = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    if (widget.animate) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulse,
      builder: (_, __) => Transform.scale(
        scale: widget.animate ? _pulse.value : 1.0,
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: AppColors.primaryGradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.4),
                blurRadius: 30,
                spreadRadius: 4,
              )
            ],
          ),
          child: Center(
            child: ClipOval(
              child: Image.asset(
                'assets/images/app_logo.png',
                width: widget.size * 0.55,
                height: widget.size * 0.55,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
