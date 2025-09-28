import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const String _historyKey = 'search_history';

  // Salva o histórico de buscas
  Future<void> saveSearchHistory(List<String> history) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_historyKey, history);
  }

  // Carrega o histórico de buscas
  Future<List<String>?> getSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_historyKey);
  }
}