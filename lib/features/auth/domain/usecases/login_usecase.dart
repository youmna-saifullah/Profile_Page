import 'package:cleanarchitecturetemplate/features/auth/domain/entities/auth_user_entity.dart';
import 'package:cleanarchitecturetemplate/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<AuthUserEntity> call(LoginParams params) {
    return _repository.login(
      name: params.name,
      email: params.email,
      password: params.password,
    );
  }
}

class LoginParams {
  const LoginParams({
    required this.name,
    required this.email,
    required this.password,
  });

  final String name;
  final String email;
  final String password;
}
