import 'dart:async';
import 'package:cleanarchitecturetemplate/core/constants/storage_keys.dart';
import 'package:cleanarchitecturetemplate/core/services/local%20storage/local_storage_service.dart';
import 'package:cleanarchitecturetemplate/features/profile/data/models/profile_model.dart';

class ProfileLocalDataSource {
  const ProfileLocalDataSource(this._localStorageService);
  //to get store data from local storage and simulate fetching profile data, logging out, and deleting the account.
  final LocalStorageService _localStorageService;

  //getprofile function
  Future<ProfileModel> getProfile() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));

    final String? savedName = await _localStorageService.readValue(StorageKeys.userName);
    final String? savedEmail = await _localStorageService.readValue(StorageKeys.userEmail);

    final Map<String, dynamic> dummyResponse = {
      'name': (savedName == null || savedName.isEmpty) ? 'User' : savedName,
      'email': (savedEmail == null || savedEmail.isEmpty)
          ? 'user@example.com'
          : savedEmail,
      'image_url': '',
    };

    return ProfileModel.fromJson(dummyResponse);
  }

  Future<void> logout() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    await _localStorageService.deleteValue(StorageKeys.userName);
    await _localStorageService.deleteValue(StorageKeys.userEmail);
  }

  Future<void> deleteAccount() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    await _localStorageService.deleteValue(StorageKeys.userName);
    await _localStorageService.deleteValue(StorageKeys.userEmail);
  }
}
