import 'dart:convert';
import 'package:http/http.dart' as http;

class DictionaryApiService {
  final _base = 'https://api.dictionaryapi.dev/api/v2/entries/en';

  Future<Map<String, dynamic>?> fetchWord(String word) async {
    final url = Uri.parse('$_base/$word');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      if (data.isNotEmpty) {
        return data[0];
      }
    }
    return null;
  }
}
