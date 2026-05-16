class VegetableModel {
  final String id;
  final String name;
  final bool isAvailable;

  VegetableModel({
    required this.id,
    required this.name,
    required this.isAvailable,
  });

  VegetableModel copyWith({
    String? id,
    String? name,
    bool? isAvailable,
  }) {
    return VegetableModel(
      id: id ?? this.id,
      name: name ?? this.name,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }

  factory VegetableModel.fromJson(Map<String, dynamic> json, String id) {
    return VegetableModel(
      id: id,
      name: json['name'],
      isAvailable: json['isAvailable'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'isAvailable': isAvailable,
    };
  }
}