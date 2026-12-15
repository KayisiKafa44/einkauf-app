class ShoppingItem {
  ShoppingItem({
    required this.id,
    required this.name,
    required this.emoji,
    required this.category,
    this.quantity = 1,
    this.unit = 'Stück',
    this.isDone = false,
  });

  final String id;
  final String name;
  final String emoji;
  final String category;
  int quantity;
  String unit;
  bool isDone;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'emoji': emoji,
        'category': category,
        'quantity': quantity,
        'unit': unit,
        'isDone': isDone,
      };

  factory ShoppingItem.fromJson(Map<String, dynamic> json) => ShoppingItem(
        id: json['id'] as String,
        name: json['name'] as String,
        emoji: json['emoji'] as String? ?? '🛒',
        category: json['category'] as String? ?? 'Sonstiges',
        quantity: (json['quantity'] as num?)?.toInt() ?? 1,
        unit: json['unit'] as String? ?? 'Stück',
        isDone: json['isDone'] as bool? ?? false,
      );
}
