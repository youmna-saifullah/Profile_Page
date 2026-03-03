import 'package:cleanarchitecturetemplate/features/profile/domain/entities/profile_entity.dart';
import 'package:cleanarchitecturetemplate/features/profile/domain/repositories/profile_repository.dart';

class GetProfileUseCase {
  const GetProfileUseCase(this._repository);

  final ProfileRepository _repository;

  Future<ProfileEntity> call() {
    return _repository.getProfile();
  }
}
