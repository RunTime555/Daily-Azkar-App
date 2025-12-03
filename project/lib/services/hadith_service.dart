import 'dart:convert';
import 'package:http/http.dart' as http;

class HadithService {
  Future<Map<String, dynamic>> fetchHadith() async {
    const String url = "https://hadithapi.com/api/books/bukhari/1?json=true";

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        final hadith = jsonData["hadiths"][0];

        return {
          "arabic": hadith["arabic_text"],
          "translation": hadith["translation"],
        };
      } else {
        throw Exception("Failed to load Hadith");
      }
    } catch (e) {
      return {
        "arabic": "خطأ في تحميل الحديث",
        "translation": "Error loading hadith: $e",
      };
    }
  }
}
