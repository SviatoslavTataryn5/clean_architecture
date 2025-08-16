import 'package:clean_architetion/features/user/presentation/bloc/user_bloc.dart';
import 'package:clean_architetion/features/user/presentation/widgets/list_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserListPage extends StatelessWidget {
  const UserListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Users")),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<UserBloc, UserState>(
              builder: (context, state) {
                if (state is UserLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is UserLoaded) {
                  return ListView.builder(
                    itemCount: state.users.length,
                    itemBuilder: (context, index) {
                      final user = state.users[index];
                      return ListTileWidget(user: user);
                    },
                  );
                } else if (state is UserError) {
                  return Center(child: Text(state.message));
                }
                return const Center(
                  child: Text('Press a button to load users.'),
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () => context.read<UserBloc>().add(GetUsers()),
            child: const Text("Load Users"),
          ),
        ],
      ),
    );
  }
}
