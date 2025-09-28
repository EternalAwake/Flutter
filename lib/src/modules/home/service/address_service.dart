// lib/src/services/address_service.dart

import 'package:desafio1/src/modules/home/model/address_model.dart';
import 'package:desafio1/src/modules/home/repositories/cep_repository.dart';
import 'package:desafio1/src/modules/home/repositories/local_repository.dart';

class AddressService {
  final CepRepository _cepRepository = CepRepository();
  final LocalRepository _localRepository = LocalRepository();

  Future<AddressModel> getAddressByCep(String cep) async {
    try {
      // 1. Busca o endereço na API
      final address = await _cepRepository.getAddressByCep(cep);

      // 2. Obtém o histórico atual
      final history = await _localRepository.getAddressHistory();

      // 3. Adiciona o novo endereço ao início da lista de histórico
      history.insert(0, address);
      
      // 4. Salva o histórico atualizado no armazenamento local
      await _localRepository.saveAddressHistory(history);

      return address;
    } catch (e) {
      // Repassa qualquer exceção para a camada superior (UI)
      rethrow;
    }
  }

  Future<List<AddressModel>> getAddressHistory() async {
    return await _localRepository.getAddressHistory();
  }
}