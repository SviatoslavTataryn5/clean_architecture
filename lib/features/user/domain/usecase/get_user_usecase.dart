import 'package:clean_architetion/features/user/domain/entities/user_entity.dart';
import 'package:clean_architetion/features/user/domain/repositories/userRepository.dart';

class GetUserUseCase {
  final UserRepository repository;

  GetUserUseCase({required this.repository});

  Future<List<UserEntity>> call() async {
    return await repository.getUsers();

  }
}