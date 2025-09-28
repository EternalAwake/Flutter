// lib/src/shared/components/last_address.dart
import 'package:flutter/material.dart';
import 'package:desafio1/src/modules/home/model/address_model.dart';

class LastAddress extends StatelessWidget {
  final AddressModel address;

  const LastAddress({
    Key? key,
    required this.address,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Último Endereço Consultado',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${address.logradouro}, ${address.bairro}', style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('${address.localidade} - ${address.uf}'),
                const SizedBox(height: 4),
                Text('CEP: ${address.cep}'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}