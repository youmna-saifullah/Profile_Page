import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:cleanarchitecturetemplate/core/enums/app_enums.dart';
import 'package:cleanarchitecturetemplate/core/theme/app_colors.dart';
import 'package:cleanarchitecturetemplate/features/auth/auth_di.dart';
import 'package:cleanarchitecturetemplate/core/router/route_names.dart';
import 'package:cleanarchitecturetemplate/core/constants/app_constants.dart';
import 'package:cleanarchitecturetemplate/core/extensions/widget_extensions.dart';
import 'package:cleanarchitecturetemplate/core/extensions/context_extensions.dart';
import 'package:cleanarchitecturetemplate/core/extensions/responsive_extension.dart';
import 'package:cleanarchitecturetemplate/core/widgets/snackbars/custom_snackbars.dart';
import 'package:cleanarchitecturetemplate/features/auth/presentation/providers/auth_provider.dart';
import 'package:cleanarchitecturetemplate/features/auth/presentation/widgets/auth_login_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = AuthDi().provideAuthProvider();

    return ChangeNotifierProvider<AuthProvider>(
      create: (_) => authProvider,
      child: const _LoginPageView(),
    );
  }
}

class _LoginPageView extends StatelessWidget {
  const _LoginPageView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              60.ht,
              Text(
                'Welcome Back',
                textAlign: TextAlign.center,
                style: context.textTheme.headlineSmall?.copyWith(
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w700,
                  color: context.colorScheme.primary,
                ),
              ),
              8.ht,
              Text(
                'Sign in with your account details',
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: AppColors.lightSubText,
                ),
              ),
              28.ht,
              Container(
                margin: EdgeInsets.symmetric(horizontal: AppConstants.hPadding),
                padding: EdgeInsets.symmetric(vertical: 10.h),
                decoration: BoxDecoration(
                  color: context.colorScheme.surface,
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                  border: Border.all(color: AppColors.border),
                ),
                child: AuthLoginForm(onSubmit: () => _handleLogin(context)),
              ),
              20.ht,
              Text(
                'By continuing, you agree to our terms.',
                textAlign: TextAlign.center,
                style: context.textTheme.bodySmall,
              ).paddingSymmetric(horizontal: AppConstants.hPadding),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleLogin(BuildContext context) async {
    context.hideKeyboard();

    final provider = context.read<AuthProvider>();
    final bool success = await provider.login();

    if (!context.mounted) return;

    if (success) {
      context.go(RouteNames.profile);
      return;
    }

    CustomSnackbar.show(
      context: context,
      message: provider.errorMessage ?? 'Please check your fields.',
      type: SnackbarType.error,
    );
  }
}
