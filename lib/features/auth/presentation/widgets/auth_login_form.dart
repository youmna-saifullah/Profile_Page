import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cleanarchitecturetemplate/core/enums/app_enums.dart';
import 'package:cleanarchitecturetemplate/core/constants/app_constants.dart';
import 'package:cleanarchitecturetemplate/core/extensions/responsive_extension.dart';
import 'package:cleanarchitecturetemplate/core/extensions/widget_extensions.dart';
import 'package:cleanarchitecturetemplate/core/widgets/inputs/custom_text_field.dart';
import 'package:cleanarchitecturetemplate/core/widgets/animated/primary_button.dart';
import 'package:cleanarchitecturetemplate/features/auth/presentation/providers/auth_provider.dart';

class AuthLoginForm extends StatefulWidget {
  const AuthLoginForm({
    super.key,
    required this.onSubmit,
  });

  final Future<void> Function() onSubmit;

  @override
  State<AuthLoginForm> createState() => _AuthLoginFormState();
}

class _AuthLoginFormState extends State<AuthLoginForm> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuthProvider>();

    return Form(
      key: provider.formKey,
      child: Column(
        children: [
          CustomTextField(
            title: 'Name',
            hint: 'Enter your name',
            controller: provider.nameController,
            fieldType: TextFieldType.name,
            prefixIcon: Icons.person_outline,
          ),
          14.ht,
          CustomTextField(
            title: 'Email',
            hint: 'Enter your email',
            controller: provider.emailController,
            fieldType: TextFieldType.email,
            prefixIcon: Icons.email_outlined,
          ),
          14.ht,
          CustomTextField(
            title: 'Password',
            hint: 'Enter your password',
            controller: provider.passwordController,
            fieldType: TextFieldType.password,
            prefixIcon: Icons.lock_outline,
            obscureText: _obscurePassword,
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
          ),
          24.ht,
          PrimaryButton(
            text: 'Login',
            isLoading: provider.isLoading,
            onPressed: provider.isLoading ? null : widget.onSubmit,
          ),
        ],
      ),
    ).paddingSymmetric(horizontal: AppConstants.hPadding);
  }
}
