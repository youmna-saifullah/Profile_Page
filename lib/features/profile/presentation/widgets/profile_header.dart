import 'package:flutter/material.dart';
import 'package:cleanarchitecturetemplate/core/theme/app_colors.dart';
import 'package:cleanarchitecturetemplate/core/widgets/more/custom_image_widget.dart';
import 'package:cleanarchitecturetemplate/core/extensions/context_extensions.dart';
import 'package:cleanarchitecturetemplate/core/extensions/responsive_extension.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.email,
  });

  final String imageUrl;
  final String name;
  final String email;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 82.w,
          width: 82.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border, width: 1.2),
          ),
          padding: EdgeInsets.all(3.w),
          child: ClipOval(
            //custom image widgdet used to load image from network with placeholder and error handling..
            child: CustomImage(image: imageUrl),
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
