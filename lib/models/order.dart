class Order {
  final String? id;
  final String medication;
  final String supplier;
  final String status;

  Order({this.id, required this.medication, required this.supplier, required this.status});

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      medication: json['medication'],
      supplier: json['supplier'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'medication': medication,
      'supplier': supplier,
      'status': status,
    };
  }
}
