import 'package:cleanarchitecturetemplate/features/profile/domain/repositories/profile_repository.dart';

class DeleteAccountUseCase {
  const DeleteAccountUseCase(this._repository);

  final ProfileRepository _repository;

  Future<void> call() {
    return _repository.deleteAccount();
  }
}
