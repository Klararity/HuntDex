import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../model/monster.dart';

class ApiService {
  final String endpoint =
      'https://bnakvbxsiylgzkshncxu.supabase.co/rest/v1/monsters?select=*&order=name.asc';

  final String apiKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJuYWt2YnhzaXlsZ3prc2huY3h1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTM4NzM1MTIsImV4cCI6MjEwOTQ0OTUxMn0.MxeFrjwCf5c8dy7hHxTkWUB635P3FTWLZ520597pM-0';

  Future<List<Monster>> getMonsters() async {
    final prefs = await SharedPreferences.getInstance();

    try {
      final response = await http.get(
        Uri.parse(endpoint),
        headers: {
          'apikey': apiKey,
          'Authorization': 'Bearer $apiKey',
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> jsonList = jsonDecode(response.body);
        List<Monster> monsters =
          jsonList.map((item) => Monster.fromJson(item)).toList();

        await prefs.setString('cached_monsters', response.body);
        return monsters;
      } else {
        throw Exception('Failed to load data.');
      }
    } catch (e) {
      String? cachedData = prefs.getString('cached_monsters');
      if (cachedData != null) {
        List<dynamic> jsonList = jsonDecode(cachedData);
        return jsonList.map((item) => Monster.fromJson(item)).toList();
      }

      throw Exception('Failed to load data.');
    }
  }
}