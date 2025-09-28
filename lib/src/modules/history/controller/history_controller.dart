// lib/src/modules/history/controller/history_controller.dart

import 'package:mobx/mobx.dart';
import 'package:desafio1/src/modules/home/model/address_model.dart';
import 'package:desafio1/src/modules/home/repositories/local_repository.dart';

part 'history_controller.g.dart';

class HistoryController = _HistoryController with _$HistoryController;

abstract class _HistoryController with Store {
  final LocalRepository _localRepository = LocalRepository();

  @observable
  ObservableList<AddressModel> history = ObservableList<AddressModel>();

  @observable
  bool isLoading = false;

  @action
  Future<void> getHistory() async {
    isLoading = true;
    try {
      final historyList = await _localRepository.getAddressHistory();
      history.clear();
      history.addAll(historyList);
    } catch (e) {
      // Você pode adicionar um tratamento de erro mais robusto aqui
      print('Erro ao carregar histórico: $e');
    } finally {
      isLoading = false;
    }
  }
}