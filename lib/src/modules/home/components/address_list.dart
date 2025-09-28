// lib/src/shared/components/address_list.dart
import 'package:flutter/material.dart';
import 'package:desafio1/src/modules/home/model/address_model.dart';

class AddressList extends StatelessWidget {
  final List<AddressModel> addresses;

  const AddressList({
    Key? key,
    required this.addresses,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (addresses.isEmpty) {
      return const Center(child: Text('Nenhum endereço encontrado.'));
    }

    return ListView.builder(
      itemCount: addresses.length,
      itemBuilder: (context, index) {
        final address = addresses[index];
        return AddressCard(address: address); // Exibe cada endereço em um card
      },
    );
  }
}

class AddressCard extends StatelessWidget {
  final AddressModel address;

  const AddressCard({
    Key? key,
    required this.address,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
    );
  }
}