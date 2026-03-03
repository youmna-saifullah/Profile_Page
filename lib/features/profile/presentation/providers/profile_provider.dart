import 'package:flutter/foundation.dart';
import 'package:cleanarchitecturetemplate/core/services/logger/logger_service.dart';
import 'package:cleanarchitecturetemplate/features/profile/domain/entities/profile_entity.dart';
import 'package:cleanarchitecturetemplate/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:cleanarchitecturetemplate/features/profile/domain/usecases/logout_usecase.dart';
import 'package:cleanarchitecturetemplate/features/profile/domain/usecases/delete_account_usecase.dart';

//ccount` to log success/errors.
class ProfileProvider extends ChangeNotifier {
  ProfileProvider({
    required GetProfileUseCase getProfileUseCase,
    required LogoutUseCase logoutUseCase,
    required DeleteAccountUseCase deleteAccountUseCase,
    LoggerService? logger,
  }) : _getProfileUseCase = getProfileUseCase,
       _logoutUseCase = logoutUseCase,
       _deleteAccountUseCase = deleteAccountUseCase,
       _logger = logger ?? LoggerService(className: 'ProfileProvider');

  // Use cases (domain layer)
  final GetProfileUseCase _getProfileUseCase;
  final LogoutUseCase _logoutUseCase;
  final DeleteAccountUseCase _deleteAccountUseCase;

  // Logger from core layer
  final LoggerService _logger;

  // UI state
  ProfileEntity? _profile;
  bool _isLoading = false;
  bool _isActionLoading = false;

  ProfileEntity? get profile => _profile;
  bool get isLoading => _isLoading;
  bool get isActionLoading => _isActionLoading;

  Future<void> loadProfile() async {
    _setLoading(true);
    try {
      _profile = await _getProfileUseCase();
      _logger.info('Profile loaded successfully');
    } catch (error, stackTrace) {
      _logger.error(
        'Failed to load profile',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    await _runAction(
      action: _logoutUseCase.call,
      successMessage: 'User logged out from profile page',
      errorMessage: 'Logout failed',
    );
  }

  Future<void> deleteAccount() async {
    await _runAction(
      action: _deleteAccountUseCase.call,
      successMessage: 'Delete account action executed',
      errorMessage: 'Delete account failed',
      logWarningOnSuccess: true,
    );
  }

  Future<void> _runAction({
    required Future<void> Function() action,
    required String successMessage,
    required String errorMessage,
    bool logWarningOnSuccess = false,
  }) async {
    _setActionLoading(true);
    try {
      await action();
      if (logWarningOnSuccess) {
        _logger.warning(successMessage);
      } else {
        _logger.info(successMessage);
      }
    } catch (error, stackTrace) {
      _logger.error(errorMessage, error: error, stackTrace: stackTrace);
      rethrow;
    } finally {
      _setActionLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setActionLoading(bool value) {
    _isActionLoading = value;
    notifyListeners();
  }
}
