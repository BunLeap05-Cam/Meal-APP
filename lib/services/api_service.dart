import 'dart:convert';
import 'package:http/http.dart' as http;

const _base = 'https://www.themealdb.com/api/json/v1/1';

class ApiService {
  static Future<List<dynamic>> fetchCategories() async {
    final res = await http.get(Uri.parse('$_base/categories.php'));
    final data = jsonDecode(res.body);
    return data['categories'] ?? [];
  }

  static Future<List<dynamic>> fetchMealsByCategory(String cat) async {
    final res = await http.get(Uri.parse('$_base/filter.php?c=$cat'));
    final data = jsonDecode(res.body);
    return data['meals'] ?? [];
  }

  static Future<Map<String, dynamic>?> fetchMealDetail(String id) async {
    final res = await http.get(Uri.parse('$_base/lookup.php?i=$id'));
    final data = jsonDecode(res.body);
    final meals = data['meals'];
    return (meals != null && meals.isNotEmpty) ? meals[0] : null;
  }

  static Future<List<dynamic>> searchMeals(String query) async {
    final res = await http.get(Uri.parse('$_base/search.php?s=$query'));
    final data = jsonDecode(res.body);
    return data['meals'] ?? [];
  }
}