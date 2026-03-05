import 'package:cleanarchitecturetemplate/features/auth/domain/entities/auth_user_entity.dart';

abstract class AuthRepository {
  Future<AuthUserEntity> login({required AuthUserEntity user});

  Future<AuthUserEntity?> getSavedUser();

  Future<void> logout();
}
