import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/data/models/order_entity.dart';
import 'order_product_model.dart';
import '../../../../core/enums/order_enum.dart';
import 'shipping_address_model.dart';

class OrderModel {
  final double totalPrice;
  final String uId;
  final ShippingAddressModel shippingAddressModel;
  final List<OrderProductModel> orderProducts;
  final String paymentMethod;
  final String? status;
  final String orderID;

  OrderModel({
    required this.totalPrice,
    required this.uId,
    required this.status,
    required this.orderID,
    required this.shippingAddressModel,
    required this.orderProducts,
    required this.paymentMethod,
  });

  /// ✅ لتحويل DocumentSnapshot إلى OrderModel
  factory OrderModel.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return OrderModel(
      orderID: doc.id,
      totalPrice: (data['totalPrice'] ?? 0).toDouble(),
      uId: data['uId']?.toString() ?? '',
      status: data['status']?.toString(),
      shippingAddressModel: ShippingAddressModel.fromJson(
        Map<String, dynamic>.from(data['shippingAddressModel'] ?? {}),
      ),
      orderProducts:
          (data['orderProducts'] as List<dynamic>?)
              ?.map(
                (e) => OrderProductModel.fromJson(Map<String, dynamic>.from(e)),
              )
              .toList() ??
          [],
      paymentMethod: data['paymentMethod']?.toString() ?? '',
    );
  }

  /// ✅ لتحويل OrderModel إلى OrderEntity
  OrderEntity toEntity() => OrderEntity(
    orderID: orderID,
    totalPrice: totalPrice,
    status: fetchEnum(),
    uId: uId,
    shippingAddressModel: shippingAddressModel.toEntity(),
    orderProducts: orderProducts.map((e) => e.toEntity()).toList(),
    paymentMethod: paymentMethod,
    id: '',
  );

  OrderStatusEnum fetchEnum() {
    return OrderStatusEnum.values.firstWhere(
      (e) => e.name == (status ?? 'pending'),
      orElse: () => OrderStatusEnum.pending,
    );
  }
}
