import 'package:clean_architetion/features/user/data/models/user_model.dart';

abstract class RemoteUserDataSource {
  Future<List<UserModel>> getUsers();
}
