class SubscriptionModel {
  final int? id;
  final String name;
  final String startDate;
  final String endDate;
  final double price;

  SubscriptionModel({
    this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'startDate': startDate,
      'endDate': endDate,
      'price': price,
    };
  }

  factory SubscriptionModel.fromMap(Map<String, dynamic> map) {
    return SubscriptionModel(
      id: map['id'],
      name: map['name'],
      startDate: map['startDate'],
      endDate: map['endDate'],
      price: map['price'],
    );
  }
}
