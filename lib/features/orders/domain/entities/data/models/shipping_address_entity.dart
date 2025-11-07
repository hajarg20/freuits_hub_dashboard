class ShippingAddressEntity {
  String? name;
  String? phone;
  String? address;
  String? city;
  String? email;
  String? floor;

  ShippingAddressEntity({
    this.name,
    this.phone,
    this.address,
    this.floor,
    this.city,
    this.email,
    required String street,
    required String postalCode,
  });

  @override
  String toString() {
    return '$address $floor $city';
  }
}
