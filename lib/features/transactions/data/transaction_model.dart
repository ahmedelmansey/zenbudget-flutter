class TransactionModel {
  final String? id;
  final double amount;
  final String type;
  final String categoryId;
  final String? categoryName;
  final String description;
  final DateTime date;

  const TransactionModel({
    this.id,
    required this.amount,
    required this.type,
    required this.categoryId,
    this.categoryName,
    this.description = '',
    required this.date,
  });

  /// Factory constructor to safely parse JSON dynamic objects from API responses
  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    String? extractedCategoryName;

    if (json['category'] != null && json['category'] is Map<String, dynamic>) {
      extractedCategoryName = json['category']['name']?.toString();
    } else {
      extractedCategoryName = json['categoryName']?.toString();
    }

    return TransactionModel(
      id: json['id']?.toString(),
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      type: json['type']?.toString() ?? 'expense',
      categoryId: json['categoryId']?.toString() ?? '',
      categoryName: extractedCategoryName,
      description: json['description']?.toString() ?? '',
      date: json['date'] != null
          ? DateTime.tryParse(json['date'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  /// Converts the instance to a JSON Map payload for API submissions
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'amount': amount,
      'type': type,
      'categoryId': categoryId,
      'description': description,
      'date': date.toUtc().toIso8601String(),
    };
  }

  /// Creates a copy of this [TransactionModel] with updated fields
  TransactionModel copyWith({
    String? id,
    double? amount,
    String? type,
    String? categoryId,
    String? categoryName,
    String? description,
    DateTime? date,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      description: description ?? this.description,
      date: date ?? this.date,
    );
  }
}