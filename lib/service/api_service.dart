import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/monster.dart';

class ApiService {
  final String endpoint =
      'https://bnakvbxsiylgzkshncxu.supabase.co/rest/v1/monsters?select=*';

  final String apiKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJuYWt2YnhzaXlsZ3prc2huY3h1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTM4NzM1MTIsImV4cCI6MjEwOTQ0OTUxMn0.MxeFrjwCf5c8dy7hHxTkWUB635P3FTWLZ520597pM-0';

  Future<List<Monster>> getMonsters() async {
    final response = await http.get(
      Uri.parse(endpoint),
      headers: {
        'apikey': apiKey,
        'Authorization': 'Bearer $apiKey',
      },
    );

    if (response.statusCode == 200) {
      List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((item) => Monster.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }
}
