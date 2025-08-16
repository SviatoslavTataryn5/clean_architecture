import 'package:clean_architetion/features/user/data/repositories/user_repository_impl.dart';
import 'package:clean_architetion/features/user/domain/usecase/get_user_usecase.dart';
import 'package:clean_architetion/features/user/presentation/bloc/user_bloc.dart';
import 'package:clean_architetion/router.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'features/user/data/data_souces/remote_user_data_source.dart';
import 'features/user/data/data_souces/remote_user_data_source_impl.dart';
import 'features/user/domain/repositories/userRepository.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // External
  getIt.registerSingleton<Dio>(Dio());

  // Data Layer
  getIt.registerLazySingleton<RemoteUserDataSource>(
    () => RemoteUserDataSourceImpl(dio: getIt<Dio>()),
  );
  getIt.registerLazySingleton<UserRepository>(
    () =>
        UserRepositoryImpl(remoteUserDataSource: getIt<RemoteUserDataSource>()),
  );

  // Domain Layer
  getIt.registerLazySingleton<GetUserUseCase>(
    () => GetUserUseCase(repository: getIt<UserRepository>()),
  );

  // Presentation Layer (BLoC)
  getIt.registerFactory<UserBloc>(() => UserBloc(getIt<GetUserUseCase>()));

  getIt.registerSingleton<AppRouter>(AppRouter());
}
