// lib/src/shared/components/address_card.dart

import 'package:flutter/material.dart';
import 'package:desafio1/src/modules/home/model/address_model.dart';

class AddressCard extends StatelessWidget {
  final AddressModel address;

  const AddressCard({
    super.key,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${address.logradouro}, ${address.bairro}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text('${address.localidade} - ${address.uf}'),
            const SizedBox(height: 4),
            Text('CEP: ${address.cep}'),
          ],
        ),
      ),
    );
  }
}