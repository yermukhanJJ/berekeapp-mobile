abstract class ProductFormEvent {}

class ProductFormSubmitted extends ProductFormEvent {
  final String id;
  final String price;
  final String unit;
  final String description;

  ProductFormSubmitted({
    required this.id,
    required this.price,
    required this.unit,
    required this.description,
  });
}