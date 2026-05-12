class ProductModel {
  final int id;
  final String name;
  final double price;
  final String description;
  final String createdAt;
  final String updatedAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      price: double.parse(json['price'].toString()),
      description: json['description'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}

class ProductListResponseModel {
  final bool success;
  final String message;
  final List<ProductModel> products;

  ProductListResponseModel({
    required this.success,
    required this.message,
    required this.products,
  });

  factory ProductListResponseModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> productList = json['data']['products'];
    return ProductListResponseModel(
      success: json['success'],
      message: json['message'],
      products: productList.map((e) => ProductModel.fromJson(e)).toList(),
    );
  }
}

class SubmitResponseModel {
  final bool success;
  final String message;
  final dynamic data;

  SubmitResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory SubmitResponseModel.fromJson(Map<String, dynamic> json) {
    return SubmitResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'],
    );
  }
}
