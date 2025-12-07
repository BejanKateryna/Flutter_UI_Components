import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Bulină de 56x56 cu icon în centru + etichetă dedesubt (ca în mock)
class SpecialityChip extends StatelessWidget {
  final String icon;   // path imagine
  final String label;
  const SpecialityChip({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: const BoxDecoration(
            color: AppTheme.chip,         // verde pal
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Image.asset(
              icon,
              width: 22,
              height: 22,
              color: AppTheme.tealIcon,   // culoarea iconului ca în design
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 96,                      // ca să nu sară pe 2 rânduri
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: AppTheme.text),
          ),
        ),
      ],
    );
  }
}
