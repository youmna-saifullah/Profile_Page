import 'package:cleanarchitecturetemplate/features/profile/data/datasources/profile_local_data_source.dart';
import 'package:cleanarchitecturetemplate/features/profile/domain/entities/profile_entity.dart';
import 'package:cleanarchitecturetemplate/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._localDataSource);

  final ProfileLocalDataSource _localDataSource;

  @override
  Future<ProfileEntity> getProfile() {
    return _localDataSource.getProfile();
  }

  @override
  Future<void> logout() {
    return _localDataSource.logout();
  }

  @override
  Future<void> deleteAccount() {
    return _localDataSource.deleteAccount();
  }
}
