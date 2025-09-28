import 'package:desafio1/src/shared/storage/local_storage.dart';
import 'package:desafio1/src/modules/home/model/address_model.dart';
import 'dart:convert';

class LocalRepository {
  final LocalStorage _localStorage = LocalStorage();

  Future<void> saveAddressHistory(List<AddressModel> addresses) async {
    final List<String> historyJson = addresses.map((addr) => jsonEncode(addr.toJson())).toList();
    await _localStorage.saveSearchHistory(historyJson);
  }

  Future<List<AddressModel>> getAddressHistory() async {
    final historyJson = await _localStorage.getSearchHistory();
    if (historyJson != null) {
      return historyJson.map((json) => AddressModel.fromJson(jsonDecode(json))).toList();
    }
    return [];
  }
}