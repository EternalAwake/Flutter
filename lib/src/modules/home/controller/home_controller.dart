// lib/src/modules/home/controller/home_controller.dart

import 'package:desafio1/src/modules/home/model/address_model.dart';
import 'package:desafio1/src/modules/home/service/address_service.dart';
import 'package:mobx/mobx.dart';
import 'dart:io' show Platform;
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

// Este comando vai gerar o código MobX
part 'home_controller.g.dart';

class HomeController = _HomeController with _$HomeController;

abstract class _HomeController with Store {
  final AddressService _addressService = AddressService();

  // Estado observável para a pesquisa de CEP
  @observable
  AddressModel? address;

  // Estado observável para o loading
  @observable
  bool isLoading = false;

  // Estado observável para a mensagem de erro
  @observable
  String? errorMessage;

  @action
  Future<void> getAddressByCep(String cep) async {
    isLoading = true;
    errorMessage = null; // Limpa a mensagem de erro anterior

    try {
      address = await _addressService.getAddressByCep(cep);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> launchMap() async {
    if (address == null) {
      errorMessage = 'Nenhum endereço consultado para traçar a rota.';
      return;
    }

    try {
      // 1. Obter a localização atual do usuário
      final position = await _determinePosition();
      final currentLat = position.latitude;
      final currentLon = position.longitude;

      // 2. Tentar obter as coordenadas do endereço consultado (se houver)
      // O ViaCEP não fornece coordenadas, então usaremos um serviço de geocodificação
      // Exemplo para um endereço fixo: (latitude e longitude de São Paulo)
      // Você precisaria de uma API de geocodificação para fazer isso de forma dinâmica
      final destinationLat = -23.5505; // Exemplo de Latitude
      final destinationLon = -46.6333; // Exemplo de Longitude

      // 3. Criar a URL do mapa com a rota
      final String googleMapsUrl = Platform.isAndroid
          ? 'https://www.google.com/maps/dir/?api=1&origin=$currentLat,$currentLon&destination=$destinationLat,$destinationLon&travelmode=driving'
          : 'https://maps.apple.com/?saddr=$currentLat,$currentLon&daddr=$destinationLat,$destinationLon';

      if (await canLaunchUrl(Uri.parse(googleMapsUrl))) {
        await launchUrl(Uri.parse(googleMapsUrl));
      } else {
        errorMessage = 'Não foi possível abrir o aplicativo de mapas.';
      }
    } catch (e) {
      errorMessage = 'Erro ao obter a localização ou abrir o mapa: $e';
    }
  }

  // Método auxiliar para obter a localização
  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Serviço de localização desabilitado.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Permissões de localização negadas.');
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Permissões de localização negadas permanentemente, não podemos solicitar permissões.');
    }

    return await Geolocator.getCurrentPosition();
  }
}