import 'package:flutter/material.dart';
import 'package:cleanarchitecturetemplate/core/theme/app_colors.dart';
import 'package:cleanarchitecturetemplate/core/extensions/context_extensions.dart';
import 'package:cleanarchitecturetemplate/core/extensions/responsive_extension.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.email,
  });

  final String name;
  final String email;

  String get _initial {
    if (name.trim().isEmpty) return 'U';
    return name.trim().substring(0, 1).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 82.w,
          width: 82.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colorScheme.primary.withValues(alpha: 0.12),
            border: Border.all(color: AppColors.border, width: 1.2),
          ),
          alignment: Alignment.center,
          child: Text(
            _initial,
            style: context.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: context.colorScheme.primary,
            ),
          ),
        ),
        14.ht,
        Text(
          name,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        4.ht,
        Text(
          email,
          style: context.textTheme.bodySmall?.copyWith(
            color: AppColors.lightSubText,
          ),
        ),
      ],
    );
  }
}
