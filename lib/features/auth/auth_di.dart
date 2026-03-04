import 'package:get_it/get_it.dart';
import 'package:cleanarchitecturetemplate/features/auth/domain/repositories/auth_repository.dart';
import 'package:cleanarchitecturetemplate/features/auth/domain/usecases/login_usecase.dart';
import 'package:cleanarchitecturetemplate/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:cleanarchitecturetemplate/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:cleanarchitecturetemplate/features/auth/presentation/providers/auth_provider.dart';
import 'package:cleanarchitecturetemplate/core/services/local%20storage/local_storage_service.dart';

class AuthDi {
  AuthDi({GetIt? locator}) : _di = locator ?? GetIt.instance;

  final GetIt _di;

  static bool _isInitialized = false;

  void init() {
    if (_isInitialized) return;

    _di.registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSource(_di<LocalStorageService>()),
    );

    _di.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(_di<AuthLocalDataSource>()),
    );

    _di.registerLazySingleton<LoginUseCase>(
      () => LoginUseCase(_di<AuthRepository>()),
    );

    _di.registerFactory<AuthProvider>(
      () => AuthProvider(
        loginUseCase: _di<LoginUseCase>(),
      ),
    );

    _isInitialized = true;
  }

  AuthProvider provideAuthProvider() {
    if (!_isInitialized) {
      init();
    }

    return _di<AuthProvider>();
  }
}

// using:
// ChangeNotifierProvider(
// create: (_) => sl<AuthProvider>(),
// );
// or
// class LoginPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => sl<AuthProvider>(),
//       child: const LoginView(),
//     );
//   }
// }
