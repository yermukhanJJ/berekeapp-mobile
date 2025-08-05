import 'package:berekeapp/menu/bloc/menu_event.dart';
import 'package:berekeapp/menu/bloc/menu_state.dart';
import 'package:berekeapp/menu/menu_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final MenuApi api;

  MenuBloc({required this.api}) : super(MenuInitial()) {
    on<MenuNavigated>(_navigate);
    on<InitialEvent>(_initial);
  }

  Future<void> _navigate(
      MenuNavigated event,
      Emitter<MenuState> emit,
      ) async {
    emit(MenuLoading());
    emit(MenuNavigateState(event.navigate));
  }

  Future<void> _initial(InitialEvent event, Emitter<MenuState> emit) async {
    emit(MenuLoading());
    try {
      final r = await api.getUser();
      emit(MenuInitialized(r.username, r.userId));
    } catch (e) {
      emit(MenuFailure(e.toString()));
    }
  }
}