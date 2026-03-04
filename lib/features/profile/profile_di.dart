import 'package:get_it/get_it.dart';
import 'package:cleanarchitecturetemplate/core/services/local%20storage/local_storage_service.dart';
import 'package:cleanarchitecturetemplate/features/profile/domain/repositories/profile_repository.dart';
import 'package:cleanarchitecturetemplate/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:cleanarchitecturetemplate/features/profile/domain/usecases/logout_usecase.dart';
import 'package:cleanarchitecturetemplate/features/profile/domain/usecases/delete_account_usecase.dart';
import 'package:cleanarchitecturetemplate/features/profile/data/datasources/profile_local_data_source.dart';
import 'package:cleanarchitecturetemplate/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:cleanarchitecturetemplate/features/profile/presentation/providers/profile_provider.dart';

class ProfileDi {
  ProfileDi({GetIt? locator}) : _di = locator ?? GetIt.instance;

  final GetIt _di;

  static bool _isInitialized = false;

  void init() {
    if (_isInitialized) return;

    _di.registerLazySingleton<ProfileLocalDataSource>(
      () => ProfileLocalDataSource(_di<LocalStorageService>()),
    );

    _di.registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(_di<ProfileLocalDataSource>()),
    );

    _di.registerLazySingleton<GetProfileUseCase>(
      () => GetProfileUseCase(_di<ProfileRepository>()),
    );

    _di.registerLazySingleton<LogoutUseCase>(
      () => LogoutUseCase(_di<ProfileRepository>()),
    );

    _di.registerLazySingleton<DeleteAccountUseCase>(
      () => DeleteAccountUseCase(_di<ProfileRepository>()),
    );

    _di.registerFactory<ProfileProvider>(
      () => ProfileProvider(
        getProfileUseCase: _di<GetProfileUseCase>(),
        logoutUseCase: _di<LogoutUseCase>(),
        deleteAccountUseCase: _di<DeleteAccountUseCase>(),
      ),
    );

    _isInitialized = true;
  }

  ProfileProvider provideProfileProvider() {
    if (!_isInitialized) {
      init();
    }
    return _di<ProfileProvider>();
  }
}
