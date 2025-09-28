// lib/src/modules/home/page/home_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';
import 'package:desafio1/src/modules/home/controller/home_controller.dart';
import 'package:desafio1/src/shared/components/cep_input_field.dart';
import 'package:desafio1/src/modules/home/components/address_card.dart';
import 'package:desafio1/src/modules/home/components/empty_search.dart';
import 'package:desafio1/src/routes/app_routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = HomeController();
  final _cepController = TextEditingController();

  late final ReactionDisposer _disposer;

  @override
  void initState() {
    super.initState();
    _disposer = reaction(
      (_) => _controller.errorMessage,
      (String? message) {
        if (message != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    _disposer.reaction.dispose();
    _cepController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Busca de CEP'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.searchHistory);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CepInputField(
                controller: _cepController,
                onChanged: (text) {
                  if (text.length == 8) {
                    _controller.getAddressByCep(text);
                  }
                },
              ),
              const SizedBox(height: 16),
              Observer(
                builder: (_) {
                  if (_controller.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (_controller.address != null) {
                    return Column(
                      children: [
                        AddressCard(address: _controller.address!),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () {
                            _controller.launchMap();
                          },
                          icon: const Icon(Icons.directions),
                          label: const Text('Traçar Rota'),
                        ),
                      ],
                    );
                  }
                  if (_controller.errorMessage != null) {
                    return const EmptySearch();
                  }
                  return Container();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}