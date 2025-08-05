import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../bloc/product_bloc.dart';
import '../bloc/product_event.dart';
import '../bloc/product_state.dart';

class ProductFormPage extends StatefulWidget {
  final String productId;

  const ProductFormPage({super.key, required this.productId});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final priceController = TextEditingController();
  final unitController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (_) => Provider.of<ProductFormBloc>(context),
      child: BlocConsumer<ProductFormBloc, ProductFormState>(
        listener: (context, state) {
          if (state is ProductFormSuccess) {
            Navigator.popUntil(context, ModalRoute.withName('/menu'));
          } else if (state is ProductFormFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.error}')),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: const Text('Add Product')),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text('Product ID: ${widget.productId}'),
                  TextField(
                    controller: priceController,
                    decoration: const InputDecoration(labelText: 'Price'),
                  ),
                  TextField(
                    controller: unitController,
                    decoration: const InputDecoration(labelText: 'Unit'),
                  ),
                  TextField(
                    controller: descriptionController,
                    decoration: const InputDecoration(labelText: 'Description'),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: state is ProductFormLoading
                        ? null
                        : () {
                      context.read<ProductFormBloc>().add(
                        ProductFormSubmitted(
                          id: widget.productId,
                          price: priceController.text,
                          unit: unitController.text,
                          description: descriptionController.text,
                        ),
                      );
                    },
                    child: state is ProductFormLoading
                        ? const CircularProgressIndicator()
                        : const Text('Save Product'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}