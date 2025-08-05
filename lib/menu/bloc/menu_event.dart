abstract class MenuEvent {}

class MenuNavigated extends MenuEvent {
  final MenuNavigate navigate;

  MenuNavigated(this.navigate);
}

class InitialEvent extends MenuEvent {}

enum MenuNavigate {
  logout, productList, addProduct
}