import 'package:cleanarchitecturetemplate/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:cleanarchitecturetemplate/features/auth/domain/entities/auth_user_entity.dart';
import 'package:cleanarchitecturetemplate/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._localDataSource);
  //object is created with a dependency on AuthLocalDataSource, which is injected through the constructor. 
  //This allows the repository to use the local data source for performing authentication-related operations, such as login, retrieving saved user data, and logout.
  final AuthLocalDataSource _localDataSource;

  @override
  Future<AuthUserEntity> login({
    required String name,
    required String email,
    required String password,
  }) {
    return _localDataSource.login(
      name: name,
      email: email,
      password: password,
    );
  }

  @override
  Future<AuthUserEntity?> getSavedUser() {
    return _localDataSource.getSavedUser();
  }

  @override
  Future<void> logout() {
    return _localDataSource.logout();
  }
}
