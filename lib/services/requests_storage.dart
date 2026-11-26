import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/help_request.dart';

class RequestsStorage {
  static const _key = 'aoun_requests';

  static Future<List<HelpRequest>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw
        .map((s) => HelpRequest.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  static Future<void> save(List<HelpRequest> requests) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        _key, requests.map((r) => jsonEncode(r.toJson())).toList());
  }
}
