import '../../domain/entities/data/models/shipping_address_entity.dart';

class ShippingAddressModel {
  final String city;
  final String street;
  final String phone;
  final String postalCode;

  ShippingAddressModel({
    required this.city,
    required this.street,
    required this.phone,
    required this.postalCode,
  });

  factory ShippingAddressModel.fromJson(Map<String, dynamic> json) =>
      ShippingAddressModel(
        city: json['city']?.toString() ?? '',
        street: json['street']?.toString() ?? '',
        phone: json['phone']?.toString() ?? '',
        postalCode: json['postalCode']?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
    'city': city,
    'street': street,
    'phone': phone,
    'postalCode': postalCode,
  };

  ShippingAddressEntity toEntity() => ShippingAddressEntity(
    city: city,
    street: street,
    phone: phone,
    postalCode: postalCode,
  );
}
