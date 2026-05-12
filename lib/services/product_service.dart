import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';
import '../utils/app_constants.dart';

class ProductService {
  Map<String, String> _headers(String token) => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer $token',
  };

  Future<List<ProductModel>> getProducts(String token) async {
    final url = Uri.parse('${AppConstants.baseUrl}/api/products');

    final response = await http.get(url, headers: _headers(token));
    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['success'] == true) {
      return ProductListResponseModel.fromJson(data).products;
    } else {
      throw Exception(data['message'] ?? 'Gagal memuat produk');
    }
  }

  Future<void> createProduct(
    String token, {
    required String name,
    required int price,
    required String description,
  }) async {
    final url = Uri.parse('${AppConstants.baseUrl}/api/products');

    final response = await http.post(
      url,
      headers: _headers(token),
      body: jsonEncode({
        'name': name,
        'price': price,
        'description': description,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception(data['message'] ?? 'Gagal membuat produk');
    }
  }

  Future<void> deleteProduct(String token, int productId) async {
    final url = Uri.parse('${AppConstants.baseUrl}/api/products/$productId');

    final response = await http.delete(url, headers: _headers(token));
    final data = jsonDecode(response.body);

    if (response.statusCode != 200) {
      throw Exception(data['message'] ?? 'Gagal menghapus produk');
    }
  }

  Future<SubmitResponseModel> submitTugas(
    String token, {
    required String name,
    required int price,
    required String description,
    required String githubUrl,
  }) async {
    final url = Uri.parse('${AppConstants.baseUrl}/api/products/submit');

    final response = await http.post(
      url,
      headers: _headers(token),
      body: jsonEncode({
        'name': name,
        'price': price,
        'description': description,
        'github_url': githubUrl,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return SubmitResponseModel.fromJson(data);
    } else {
      throw Exception(data['message'] ?? 'Gagal submit tugas');
    }
  }
}
