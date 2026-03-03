import 'package:flutter/material.dart';
import 'package:cleanarchitecturetemplate/core/theme/app_colors.dart';
import 'package:cleanarchitecturetemplate/core/widgets/buttons/custom_text_button.dart';
import 'package:cleanarchitecturetemplate/core/extensions/context_extensions.dart';
import 'package:cleanarchitecturetemplate/core/extensions/responsive_extension.dart';

class ProfileConfirmationDialogContent extends StatelessWidget {
  const ProfileConfirmationDialogContent({
    super.key,
    required this.message,
    required this.yesLabel,
    required this.noLabel,
    required this.onYesPressed,
    required this.onNoPressed,
  });

  final String message;
  final String yesLabel;
  final String noLabel;
  final VoidCallback onYesPressed;
  final VoidCallback onNoPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          message,
          textAlign: TextAlign.center,
          style: context.textTheme.bodyMedium,
        ),
        14.ht,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextButton(text: noLabel, onPressed: onNoPressed),
            20.wt,
            CustomTextButton(
              text: yesLabel,
              textColor: AppColors.error,
              onPressed: onYesPressed,
            ),
          ],
        ),
      ],
    );
  }
}
