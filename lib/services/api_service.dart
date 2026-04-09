import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String url = "https://dummyjson.com/products";

  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      List data = jsonData['products'];
      return data.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception("Lỗi API");
    }
  }
}