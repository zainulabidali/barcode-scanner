import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<String?> fetchProductName(String barcode) async {
    final url = Uri.parse("https://world.openfoodfacts.org/api/v0/product/$barcode.json");

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["status"] == 1) {
          return data["product"]["product_name"] ?? "Unknown Product";
        } else {
          return "Unknown Product";
        }
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
