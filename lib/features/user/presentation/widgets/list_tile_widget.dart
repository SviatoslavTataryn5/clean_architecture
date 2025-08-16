import 'package:clean_architetion/features/user/domain/entities/user_entity.dart';
import 'package:flutter/material.dart';

class ListTileWidget extends StatelessWidget {
  final UserEntity user;
  const ListTileWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(user.name),
      subtitle: Text(user.email),
      leading: const CircleAvatar(
        child: Icon(Icons.person),
      ),
    );
  }
}
