class ShopModel {
  String id;
  String shopName;
  String ownerName;
  String email;
  String phoneNumber;
  String address;
  String status;

  ShopModel({
    required this.id,
    required this.shopName,
    required this.ownerName,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      'shopName': shopName,
      'ownerName': ownerName,
      'email': email,
      'phoneNumber': phoneNumber,
      'address': address,
      'status': status,
    };
  }
}