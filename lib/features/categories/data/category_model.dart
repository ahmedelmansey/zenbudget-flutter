class CategoryModel {
  final String id;
  final String name;
  final String icon;
  final String color;
  final String type;
  final bool isSystem;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.type,
    required this.isSystem,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
      color: json['color'] ?? '#4F8EF7',
      type: json['type'].toString(),
      isSystem: json['isSystem'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'color': color,
      'type': type,
      'isSystem': isSystem,
    };
  }

  /// Returns the English localized name for default/system categories
  String get localizedName {
    final lowerName = name.toLowerCase().trim();

    switch (lowerName) {
    // Expenses / Harcamalar
      case 'market':
      case 'gıda':
      case 'gıda & market':
        return 'Groceries';
      case 'fatura':
      case 'faturalar':
        return 'Bills & Utilities';
      case 'ulaşım':
      case 'trns':
        return 'Transportation';
      case 'eğlence':
        return 'Entertainment';
      case 'sağlık':
        return 'Health & Medical';
      case 'alışveriş':
        return 'Shopping';
      case 'kira':
        return 'Rent';
      case 'restoran':
      case 'yeme içme':
      case 'dışarıda yemek':
        return 'Dining & Food';
      case 'تعليم':
      case 'eğitim':
        return 'Education';
      case 'tatil':
      case 'seyahat':
        return 'Travel & Vacation';
      case 'diğer':
        return 'Other';

    // Income / Gelirler
      case 'maaş':
        return 'Salary';
      case 'ek gelir':
      case 'yan gelir':
        return 'Side Income';
      case 'yatırım':
        return 'Investment';
      case 'hediye':
        return 'Gift';
      case 'satış':
        return 'Sales';

      default:
        return name;
    }
  }
}