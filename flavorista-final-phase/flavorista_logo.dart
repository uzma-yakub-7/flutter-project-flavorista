import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FlavoristaLogo extends StatelessWidget {
  final double size;
  final bool showTagline;

  const FlavoristaLogo({
    super.key,
    this.size = 76,
    this.showTagline = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final wordColor = isDark ? const Color(0xFFFDF6F0) : AppTheme.espressoDark;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryCoral, AppTheme.secondaryAmber],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(size * 0.28),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryCoral.withValues(alpha: 0.32),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Icon(
                Icons.restaurant_menu_rounded,
                color: Colors.white,
                size: size * 0.52,
              ),
            ),
            Positioned(
              right: -2,
              top: -2,
              child: Container(
                width: size * 0.24,
                height: size * 0.24,
                decoration: BoxDecoration(
                  color: AppTheme.accentMint,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'FLAVORISTA',
          style: TextStyle(
            fontSize: size * 0.34,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.8,
            color: wordColor,
          ),
        ),
        if (showTagline) ...[
          const SizedBox(height: 4),
          Text(
            'Restaurant & Menu Management',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.secondaryAmber,
            ),
          ),
        ],
      ],
    );
  }
}
