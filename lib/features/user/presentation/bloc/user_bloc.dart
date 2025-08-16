import 'package:bloc/bloc.dart';
import 'package:clean_architetion/features/user/domain/entities/user_entity.dart';
import 'package:clean_architetion/features/user/domain/usecase/get_user_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'user_event.dart';

part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUserUseCase getUserUseCase;

  UserBloc(this.getUserUseCase) : super(UserInitial()) {
    on<GetUsers>(_onGetUsers);
  }

  Future<void> _onGetUsers(GetUsers event, Emitter<UserState> emit) async {
    emit(UserLoading());
    try {
      final users = await getUserUseCase.call();
      emit(UserLoaded(users));
    } catch (_) {
      emit(UserError('Failed to fetch users'));
    }
  }
}
