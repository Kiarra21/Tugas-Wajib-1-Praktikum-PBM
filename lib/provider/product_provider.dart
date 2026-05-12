import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';

enum ProductStatus { initial, loading, loaded, submitting, error }

class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();

  ProductStatus _status = ProductStatus.initial;
  List<ProductModel> _products = [];
  String? _errorMessage;
  bool _submitSuccess = false;

  ProductStatus get status => _status;
  List<ProductModel> get products => _products;
  String? get errorMessage => _errorMessage;
  bool get submitSuccess => _submitSuccess;

  Future<void> fetchProducts(String token) async {
    _status = ProductStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _productService.getProducts(token);
      _status = ProductStatus.loaded;
    } catch (e) {
      _status = ProductStatus.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }
    notifyListeners();
  }

  Future<bool> createProduct(
    String token, {
    required String name,
    required int price,
    required String description,
  }) async {
    _status = ProductStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      await _productService.createProduct(
        token,
        name: name,
        price: price,
        description: description,
      );
      await fetchProducts(token);
      return true;
    } catch (e) {
      _status = ProductStatus.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteProduct(String token, int productId) async {
    try {
      await _productService.deleteProduct(token, productId);
      _products.removeWhere((p) => p.id == productId);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> submitTugas(
    String token, {
    required String name,
    required int price,
    required String description,
    required String githubUrl,
  }) async {
    _status = ProductStatus.submitting;
    _submitSuccess = false;
    _errorMessage = null;
    notifyListeners();

    try {
      await _productService.submitTugas(
        token,
        name: name,
        price: price,
        description: description,
        githubUrl: githubUrl,
      );
      _submitSuccess = true;
      _status = ProductStatus.loaded;
      notifyListeners();
      return true;
    } catch (e) {
      _status = ProductStatus.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
