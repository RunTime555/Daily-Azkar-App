import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/history_model.dart';

class HistoryService {
  final String baseUrl = "https://api.npoint.io/YOUR_API_URL";

  Future<List<HistoryModel>> fetchHistory() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        return data.map((item) => HistoryModel.fromJson(item)).toList();
      } else {
        throw Exception("Failed to load history data");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
}
