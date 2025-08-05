import 'package:berekeapp/menu/bloc/menu_event.dart';

abstract class MenuState {}

class MenuInitial extends MenuState {

}

class MenuInitialized extends MenuState {
  final String username;
  final int userId;

  MenuInitialized(this.username, this.userId);
}

class MenuNavigateState extends MenuState {
  final MenuNavigate navigate;

  MenuNavigateState(this.navigate);

}

class MenuLoading extends MenuState {}

class MenuFailure extends MenuState {
  final String error;
  MenuFailure(this.error);
}