import 'package:cleanarchitecturetemplate/features/auth/domain/entities/auth_user_entity.dart';

abstract class AuthRepository {
  Future<AuthUserEntity> login({
    required String name,
    required String email,
    required String password,
  });

  Future<AuthUserEntity?> getSavedUser();

  Future<void> logout();
}
