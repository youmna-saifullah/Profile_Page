import 'package:flutter/material.dart';
import 'package:cleanarchitecturetemplate/core/services/logger/logger_service.dart';
import 'package:cleanarchitecturetemplate/features/auth/domain/entities/auth_user_entity.dart';
import 'package:cleanarchitecturetemplate/features/auth/domain/usecases/login_usecase.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({
    required LoginUseCase loginUseCase,
    LoggerService? logger,
  }) : _loginUseCase = loginUseCase,
       _logger = logger ?? LoggerService(className: 'AuthProvider');

  final LoginUseCase _loginUseCase;
  final LoggerService _logger;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> login() async {
    final bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return false;
    }

    _setLoading(true);
    _errorMessage = null;

    try {
      await _loginUseCase(
        AuthUserEntity(
          name: nameController.text.trim(),
          email: emailController.text.trim(),
          password: passwordController.text,
        ),
      );
      _logger.info('Login success and user data stored locally');
      return true;
    } catch (error, stackTrace) {
      _errorMessage = 'Unable to login. Please try again.';
      _logger.error(
        'Login failed',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
