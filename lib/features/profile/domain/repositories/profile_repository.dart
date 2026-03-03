import 'package:cleanarchitecturetemplate/features/profile/domain/entities/profile_entity.dart';

// reposatry for profile feature to get profile data, logout and delete account.
abstract class ProfileRepository {
  Future<ProfileEntity> getProfile();
  Future<void> logout();
  Future<void> deleteAccount();
}