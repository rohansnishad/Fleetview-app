import 'package:flutter/cupertino.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';

/// Reusable FleetView brand logo widget with graceful fallback.
class FleetViewLogo extends StatelessWidget {
  const FleetViewLogo({
    super.key,
    required this.height,
  });

  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/fleetview_logo.png',
      height: height,
      fit: BoxFit.contain,
      semanticLabel: AppStrings.appName,
      errorBuilder: (_, __, ___) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              CupertinoIcons.compass_fill,
              color: AppColors.primary,
              size: height * 0.85,
            ),
            const SizedBox(width: 8),
            Text(
              'FLEETVIEW',
              style: TextStyle(
                fontSize: height * 0.62,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryText,
                letterSpacing: 1.2,
              ),
            ),
          ],
        );
      },
    );
  }
}
