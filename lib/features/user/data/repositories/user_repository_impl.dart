import 'package:clean_architetion/features/user/data/data_souces/remote_user_data_source.dart';
import 'package:clean_architetion/features/user/domain/entities/user_entity.dart';
import 'package:clean_architetion/features/user/domain/repositories/userRepository.dart';

class UserRepositoryImpl implements UserRepository {
  final RemoteUserDataSource remoteUserDataSource;

  UserRepositoryImpl({required this.remoteUserDataSource});

  @override
  Future<List<UserEntity>> getUsers() async {
    final userModels = await remoteUserDataSource.getUsers();
    return userModels
        .map(
          (model) =>
          UserEntity(id: model.id, name: model.name, email: model.email),
    )
        .toList();
  }
}