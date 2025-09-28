import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:desafio1/src/modules/history/controller/history_controller.dart';
import 'package:desafio1/src/modules/home/components/address_list.dart';
import 'package:desafio1/src/modules/home/components/empty_search.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final _controller = HistoryController();

  @override
  void initState() {
    super.initState();
    // Carrega o histórico de forma automática ao entrar na página
    _controller.getHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Histórico de Consultas'),
      ),
      body: Observer(
        builder: (_) {
          if (_controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (_controller.history.isEmpty) {
            return const EmptySearch();
          }
          return AddressList(addresses: _controller.history.toList());
        },
      ),
    );
  }
}