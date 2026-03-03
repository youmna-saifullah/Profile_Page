import 'package:flutter/material.dart';
import 'package:cleanarchitecturetemplate/core/theme/app_colors.dart';
import 'package:cleanarchitecturetemplate/core/constants/app_constants.dart';
import 'package:cleanarchitecturetemplate/core/extensions/context_extensions.dart';
import 'package:cleanarchitecturetemplate/core/extensions/responsive_extension.dart';

class ProfileActionTile extends StatelessWidget {
  const ProfileActionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: AppConstants.hPadding),
      leading: Container(
        width: 34.w,
        height: 34.w,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.lightBackground,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18.w, color: AppColors.black),
      ),
      title: Text(title, style: context.textTheme.titleMedium),
      trailing: Icon(Icons.chevron_right, size: 18.w, color: AppColors.black),
      onTap: onTap,
    );
  }
}
