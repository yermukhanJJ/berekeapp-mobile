import 'package:berekeapp/menu/bloc/menu_bloc.dart';
import 'package:berekeapp/menu/bloc/menu_event.dart';
import 'package:berekeapp/menu/bloc/menu_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../auth/auth_service.dart';
import '../menu_api.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MenuBloc(api: MenuApi(context.read<AuthService>()))..add(InitialEvent()),
      child: BlocConsumer<MenuBloc, MenuState>(
        listener: (context, state) {
          if (state is MenuNavigateState) {
            if (state.navigate == MenuNavigate.addProduct) {
              Navigator.pushNamed(context, '/scanner');
            } else if (state.navigate == MenuNavigate.logout) {

            } else {

            }

            context.read<MenuBloc>().add(InitialEvent());
          }
        },
        builder: (context, state) {
          if (state is MenuFailure) {
            return Container(
              child: Text('ERROR'),
            );
          } else if (state is MenuInitialized) {
            return Scaffold(
              appBar: AppBar(title: const Text('Menu')),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('USERNAME: ${state.username}'),
                    const SizedBox(height: 20),
                    Text('USERID: ${state.userId}'),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        context.read<MenuBloc>().add(MenuNavigated(MenuNavigate.productList));
                      },
                      child: const Text('View Products'),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        context.read<MenuBloc>().add(MenuNavigated(MenuNavigate.addProduct));
                        // Navigator.pushNamed(context, '/scanner');
                      },
                      child: const Text('Add Product'),
                    ),
                    const SizedBox(height: 20,),
                    ElevatedButton(
                        onPressed: () {
                          context.read<MenuBloc>().add(MenuNavigated(MenuNavigate.logout));
                        },
                        child: const Text('Logout')
                    )
                  ],
                ),
              ),
            );
          } else {
            return CircularProgressIndicator();
          }
        },
      ),
    );
  }
}