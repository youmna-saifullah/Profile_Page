import 'package:cleanarchitecturetemplate/features/auth/domain/entities/auth_user_entity.dart';
import 'package:cleanarchitecturetemplate/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<AuthUserEntity> call(AuthUserEntity user) {
    return _repository.login(user: user);
  }
}
