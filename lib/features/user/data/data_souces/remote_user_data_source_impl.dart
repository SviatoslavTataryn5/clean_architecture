import 'package:clean_architetion/features/user/data/data_souces/remote_user_data_source.dart';
import 'package:clean_architetion/features/user/data/models/user_model.dart';
import 'package:dio/dio.dart';


class RemoteUserDataSourceImpl implements RemoteUserDataSource {
  final Dio dio;

  RemoteUserDataSourceImpl({required this.dio});

  @override
  Future<List<UserModel>> getUsers() async {
    final response = await dio.get(
      'https://jsonplaceholder.typicode.com/users',
    );
    if (response.statusCode == 200) {
      final List<dynamic> users = response.data;
      return users.map((user) => UserModel.fromJson(user)).toList();
    } else {
      throw Exception('Failed to fetch users');
    }
  }
}
