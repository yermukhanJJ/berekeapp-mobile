import 'package:berekeapp/product/bloc/product_event.dart';
import 'package:berekeapp/product/bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../product_api.dart';

class ProductFormBloc extends Bloc<ProductFormEvent, ProductFormState> {
  final ApiService apiService;

  ProductFormBloc({required this.apiService}) : super(ProductFormInitial()) {
    on<ProductFormSubmitted>(_onSubmitted);
  }

  Future<void> _onSubmitted(
      ProductFormSubmitted event,
      Emitter<ProductFormState> emit,
      ) async {
    emit(ProductFormLoading());
    try {
      await apiService.saveProduct({
        'id': event.id,
        'price': event.price,
        'unit': event.unit,
        'description': event.description,
      });
      emit(ProductFormSuccess());
    } catch (e) {
      emit(ProductFormFailure(e.toString()));
    }
  }
}