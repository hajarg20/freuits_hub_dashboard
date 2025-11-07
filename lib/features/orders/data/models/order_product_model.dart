import '../../domain/entities/data/models/order_product_entity.dart';

class OrderProductModel {
  final String productId;
  final String name;
  final double price;
  final int quantity;

  OrderProductModel({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
  });

  factory OrderProductModel.fromJson(Map<String, dynamic> json) =>
      OrderProductModel(
        productId: json['productId']?.toString() ?? '',
        name: json['name']?.toString() ?? '',
        price: (json['price'] ?? 0).toDouble(),
        quantity: (json['quantity'] ?? 0).toInt(),
      );

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'name': name,
    'price': price,
    'quantity': quantity,
  };

  OrderProductEntity toEntity() => OrderProductEntity(
    productId: productId,
    name: name,
    price: price,
    quantity: quantity,
    code: '',
    imageUrl: '',
  );
}
