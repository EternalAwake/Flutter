// lib/src/repositories/cep_repository.dart

import 'package:dio/dio.dart';
import 'package:desafio1/src/http/api_client.dart';
import 'package:desafio1/src/modules/home/model/address_model.dart';

class CepRepository {
  final ApiClient _apiClient = ApiClient();

  Future<AddressModel> getAddressByCep(String cep) async {
    try {
      final response = await _apiClient.dio.get('$cep/json/');
      if (response.statusCode == 200) {
        return AddressModel.fromJson(response.data);
      } else {
        throw Exception('Falha ao carregar endereço. Status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        // Se a API retornar 'true' para erro, pode ser um CEP não encontrado
        if (e.response!.data['erro'] == true) {
          throw Exception('CEP não encontrado. Por favor, verifique o CEP digitado.');
        }
      }
      rethrow;
    } catch (e) {
      throw Exception('Falha na requisição: $e');
    }
  }
}