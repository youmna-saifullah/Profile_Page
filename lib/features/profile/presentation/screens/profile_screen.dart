import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:cleanarchitecturetemplate/core/enums/app_enums.dart';
import 'package:cleanarchitecturetemplate/core/theme/app_colors.dart';
import 'package:cleanarchitecturetemplate/core/router/route_names.dart';
import 'package:cleanarchitecturetemplate/features/profile/profile_di.dart';
import 'package:cleanarchitecturetemplate/core/constants/app_constants.dart';
import 'package:cleanarchitecturetemplate/core/extensions/widget_extensions.dart';
import 'package:cleanarchitecturetemplate/core/widgets/loaders/custom_loader.dart';
import 'package:cleanarchitecturetemplate/core/widgets/dialogs/custom_dialog.dart';
import 'package:cleanarchitecturetemplate/core/extensions/context_extensions.dart';
import 'package:cleanarchitecturetemplate/core/extensions/responsive_extension.dart';
import 'package:cleanarchitecturetemplate/core/widgets/snackbars/custom_snackbars.dart';
import 'package:cleanarchitecturetemplate/features/profile/presentation/widgets/profile_header.dart';
import 'package:cleanarchitecturetemplate/features/profile/presentation/providers/profile_provider.dart';
import 'package:cleanarchitecturetemplate/features/profile/presentation/widgets/profile_action_tile.dart';
import 'package:cleanarchitecturetemplate/features/profile/presentation/widgets/profile_confirmation_dialog_content.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = ProfileDi().provideProfileProvider();

    return ChangeNotifierProvider<ProfileProvider>(
      create: (_) => profileProvider..loadProfile(),
      child: const _ProfilePageView(),
    );
  }
}

class _ProfilePageView extends StatelessWidget {
  const _ProfilePageView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<ProfileProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading || provider.profile == null) {
              return const CustomLoader().center();
            }

            final profile = provider.profile!;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                //sized box of height 16.
                16.ht,
                ProfileHeader(
                  name: profile.name,
                  email: profile.email,
                ).paddingSymmetric(horizontal: AppConstants.hPadding),
                //used from widget extension to add padding to the header and center it.
                20.ht,
                Divider(color: AppColors.border, height: 1),
                8.ht,
                ProfileActionTile(
                  icon: Icons.settings_outlined,
                  title: 'Settings',
                  onTap: () {
                    // Snackbar shows settings status message.
                    CustomSnackbar.show(
                      context: context,
                      message: 'Settings is available, no options added yet.',
                      type: SnackbarType.info,
                    );
                  },
                ),
                ProfileActionTile(
                  icon: Icons.logout,
                  title: 'Logout',
                  onTap: () => _showLogoutDialog(context),
                ),
                Divider(
                  color: AppColors.border,
                  height: 24,
                  indent: AppConstants.hPadding,
                  endIndent: AppConstants.hPadding,
                ),
                Text(
                  'Delete Account',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: AppColors.error,
                    fontWeight: FontWeight.w500,
                  ),
                ).paddingSymmetric(horizontal: AppConstants.hPadding).onTap(
                  () => _showDeleteDialog(context),
                ),
                if (provider.isActionLoading)
                  const CustomLoader(size: 28)
                      .paddingOnly(top: 20)
                      .center(),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _showLogoutDialog(BuildContext context) {
    // Dialog confirms logout user action.
    return CustomDialog.show(
      context,
      title: 'Logout',
      child: ProfileConfirmationDialogContent(
        message: 'Do you want to logout?',
        yesLabel: 'Yes',
        noLabel: 'No',
        onYesPressed: () async {
          Navigator.of(context).pop();
          await context.read<ProfileProvider>().logout();
          if (context.mounted) {
            // Snackbar shows logout success message.
            CustomSnackbar.show(
              context: context,
              message: 'Logged out successfully.',
              type: SnackbarType.success,
            );
            context.go(RouteNames.login);
          }
        },
        onNoPressed: () => Navigator.of(context).pop(),
      ),
    );
  }

  Future<void> _showDeleteDialog(BuildContext context) {
    // Dialog confirms account deletion action.
    return CustomDialog.show(
      context,
      title: 'Delete Account',
      child: ProfileConfirmationDialogContent(
        message: 'Do you want to delete account?',
        yesLabel: 'Yes',
        noLabel: 'No',
        onYesPressed: () async {
          Navigator.of(context).pop();
          await context.read<ProfileProvider>().deleteAccount();
          if (context.mounted) {
            // Snackbar shows delete result message.
            CustomSnackbar.show(
              context: context,
              message: 'Account deleted request completed.',
              type: SnackbarType.warning,
            );
            context.go(RouteNames.login);
          }
        },
        onNoPressed: () => Navigator.of(context).pop(),
      ),
    );
  }
}
