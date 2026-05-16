class OrderModel {
  String id;
  String shopName;
  double totalAmount;
  String status;

  OrderModel({
    required this.id,
    required this.shopName,
    required this.totalAmount,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      'shopName': shopName,
      'totalAmount': totalAmount,
      'status': status,
    };
  }
}