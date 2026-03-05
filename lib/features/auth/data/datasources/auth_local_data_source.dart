import 'dart:async';
import 'package:cleanarchitecturetemplate/core/constants/storage_keys.dart';
import 'package:cleanarchitecturetemplate/features/auth/data/models/auth_user_model.dart';
import 'package:cleanarchitecturetemplate/core/services/local%20storage/local_storage_service.dart';
import 'package:cleanarchitecturetemplate/features/auth/domain/entities/auth_user_entity.dart';

class AuthLocalDataSource {
  const AuthLocalDataSource(this._localStorageService);

  //create a function to simulate login and save user data to local storage.
  //LocalStorageService is a dependency used to save/read/delete secure local data.
  final LocalStorageService _localStorageService;

  Future<AuthUserModel> login({required AuthUserEntity user}) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    //It logs the action, then writes key/value into FlutterSecureStorage using the LocalStorageService, and finally returns an AuthUserModel instance with the provided name and email.
    await _localStorageService.setValue(StorageKeys.userName, user.name.trim());
    await _localStorageService.setValue(StorageKeys.userEmail, user.email.trim());

    return AuthUserModel(
      name: user.name.trim(),
      email: user.email.trim(),
      password: user.password,
    );
  }

  Future<AuthUserModel?> getSavedUser() async {
    final String? name = await _localStorageService.readValue(StorageKeys.userName);
    final String? email = await _localStorageService.readValue(StorageKeys.userEmail);
    //null safely instead of building an incomplete user model.
    if ((name == null || name.isEmpty) || (email == null || email.isEmpty)) {
      return null;
    }

    return AuthUserModel(name: name, email: email, password: '');
  }

  Future<void> logout() async {
    //It removes one key from secure storage, then the other, effectively clearing the user's data from local storage.
    await _localStorageService.deleteValue(StorageKeys.userName);
    await _localStorageService.deleteValue(StorageKeys.userEmail);
  }
}
