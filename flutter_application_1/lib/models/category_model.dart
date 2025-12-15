class CategoryModel {
  final int id;
  final String name;
  final String unit;

  CategoryModel({
    required this.id,
    required this.name,
    required this.unit,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'] ?? '',
      unit: json['unit'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'unit': unit,
    };
  }
}
