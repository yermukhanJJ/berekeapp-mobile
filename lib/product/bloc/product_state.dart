abstract class ProductFormState {}

class ProductFormInitial extends ProductFormState {}

class ProductFormLoading extends ProductFormState {}

class ProductFormSuccess extends ProductFormState {}

class ProductFormFailure extends ProductFormState {
  final String error;
  ProductFormFailure(this.error);
}