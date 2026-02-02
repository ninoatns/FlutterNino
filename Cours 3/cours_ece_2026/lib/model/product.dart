import 'package:flutter/foundation.dart';

class Product {
  final String barcode;
  final String? name;
  final String? altName;
  final String? picture;
  final String? quantity;
  final List<String>? brands;
  final List<String>? manufacturingCountries;
  final ProductNutriScore? nutriScore;
  final ProductNutriScoreLevels? nutriScoreLevels;
  final ProductNovaScore? novaScore;
  final ProductGreenScore? greenScore;
  final List<String>? ingredients;
  final String? ingredientsWithAllergens;
  final List<String>? traces;
  final List<String>? allergens;
  final Map<String, String>? additives;
  final NutrientLevels? nutrientLevels;
  final NutritionFacts? nutritionFacts;
  final bool? ingredientsFromPalmOil;
  final ProductAnalysis? containsPalmOil;
  final ProductAnalysis? isVegan;
  final ProductAnalysis? isVegetarian;

  Product({
    required this.barcode,
    this.name,
    this.altName,
    this.picture,
    this.quantity,
    this.brands,
    this.manufacturingCountries,
    this.nutriScore,
    this.nutriScoreLevels,
    this.novaScore,
    this.greenScore,
    this.ingredients,
    this.ingredientsWithAllergens,
    this.traces,
    this.allergens,
    this.additives,
    this.nutrientLevels,
    this.nutritionFacts,
    this.ingredientsFromPalmOil,
    this.containsPalmOil,
    this.isVegan,
    this.isVegetarian,
  });

  Product.fromJSON(Map<String, dynamic> json)
      : barcode = json['barcode']?.toString() ?? '',
        name = json['name'] as String?,
        altName = json['altName'] as String?,
        picture = json['picture'] as String?,
        quantity = json['quantity'] as String?,
        brands = (json['brands'] as List?)?.map((e) => e.toString()).toList(),
        manufacturingCountries = (json['manufacturingCountries'] as List?)?.map((e) => e.toString()).toList(),
        nutriScore = _parseNutriScore(json['nutriScore'] as String?),
        novaScore = _parseNovaScore(json['novaScore']?.toString()),
        greenScore = _parseGreenScore(json['ecoScore'] as String?),
        ingredients = (json['ingredients'] as List?)?.map((e) => e.toString()).toList(),
        ingredientsWithAllergens = json['ingredientsWithAllergens'] as String?,
        traces = (json['traces'] as List?)?.map((e) => e.toString()).toList(),
        allergens = (json['allergens'] as List?)?.map((e) => e.toString()).toList(),
        additives = (json['additives'] as Map?)?.cast<String, String>(),
        ingredientsFromPalmOil = json['ingredientsFromPalmOil'] as bool?,
        nutrientLevels = json['nutrientLevels'] != null ? NutrientLevels.fromJSON(json['nutrientLevels']) : null,
        nutritionFacts = json['nutritionFacts'] != null ? NutritionFacts.fromJSON(json['nutritionFacts']) : null,
        containsPalmOil = ProductAnalysis.fromString(json['containsPalmOil'] as String?),
        isVegan = ProductAnalysis.fromString(json['isVegan'] as String?),
        isVegetarian = ProductAnalysis.fromString(json['isVegetarian'] as String?),
        nutriScoreLevels = json['nutriScoreLevels'] != null ? ProductNutriScoreLevels.fromJSON(json['nutriScoreLevels']) : null;

  static ProductNutriScore? _parseNutriScore(String? v) =>
      ProductNutriScore.values.cast<ProductNutriScore?>().firstWhere(
            (e) => e?.name.toLowerCase() == v?.toLowerCase(),
        orElse: () => ProductNutriScore.unknown,
      );

  static ProductNovaScore? _parseNovaScore(String? v) =>
      ProductNovaScore.values.cast<ProductNovaScore?>().firstWhere(
            (e) => e?.name.replaceFirst('group', '') == v,
        orElse: () => ProductNovaScore.unknown,
      );

  static ProductGreenScore? _parseGreenScore(String? v) {
    if (v == 'a+') return ProductGreenScore.APlus;
    return ProductGreenScore.values.cast<ProductGreenScore?>().firstWhere(
          (e) => e?.name.toLowerCase() == v?.toLowerCase(),
      orElse: () => ProductGreenScore.unknown,
    );
  }
}

class NutritionFacts {
  final String servingSize;
  final Nutriment? calories;
  final Nutriment? fat;
  final Nutriment? saturatedFat;
  final Nutriment? carbohydrate;
  final Nutriment? sugar;
  final Nutriment? fiber;
  final Nutriment? proteins;
  final Nutriment? sodium;
  final Nutriment? salt;
  final Nutriment? energy;

  NutritionFacts({
    required this.servingSize,
    this.calories,
    this.fat,
    this.saturatedFat,
    this.carbohydrate,
    this.sugar,
    this.fiber,
    this.proteins,
    this.sodium,
    this.salt,
    this.energy,
  });

  NutritionFacts.fromJSON(Map<String, dynamic> json)
      : servingSize = json['servingSize']?.toString() ?? '',
        calories = json['calories'] != null ? Nutriment.fromJSON(json['calories']) : null,
        fat = json['fat'] != null ? Nutriment.fromJSON(json['fat']) : null,
        saturatedFat = json['saturatedFat'] != null ? Nutriment.fromJSON(json['saturatedFat']) : null,
        carbohydrate = json['carbohydrate'] != null ? Nutriment.fromJSON(json['carbohydrate']) : null,
        sugar = json['sugar'] != null ? Nutriment.fromJSON(json['sugar']) : null,
        fiber = json['fiber'] != null ? Nutriment.fromJSON(json['fiber']) : null,
        proteins = json['proteins'] != null ? Nutriment.fromJSON(json['proteins']) : null,
        sodium = json['sodium'] != null ? Nutriment.fromJSON(json['sodium']) : null,
        salt = json['salt'] != null ? Nutriment.fromJSON(json['salt']) : null,
        energy = json['energy'] != null ? Nutriment.fromJSON(json['energy']) : null;
}

class Nutriment {
  final String unit;
  final dynamic perServing;
  final dynamic per100g;

  Nutriment({required this.unit, this.perServing, this.per100g});

  Nutriment.fromJSON(Map<String, dynamic> json)
      : unit = json['unit']?.toString() ?? '',
        perServing = json['perServing'],
        per100g = json['per100g'];
}

class NutrientLevels {
  final String? salt;
  final String? saturatedFat;
  final String? sugars;
  final String? fat;

  NutrientLevels({this.salt, this.saturatedFat, this.sugars, this.fat});

  NutrientLevels.fromJSON(Map<String, dynamic> json)
      : salt = json['salt'] as String?,
        saturatedFat = json['saturatedFat'] as String?,
        sugars = json['sugars'] as String?,
        fat = json['fat'] as String?;
}

class ProductNutriScoreLevels {
  final ProductNutriScoreLevel? energy;
  final ProductNutriScoreLevel? fiber;
  final ProductNutriScoreLevel? fruitsVegetablesLegumes;
  final ProductNutriScoreLevel? proteins;
  final ProductNutriScoreLevel? salt;
  final ProductNutriScoreLevel? saturatedFat;
  final ProductNutriScoreLevel? sugars;

  ProductNutriScoreLevels({
    this.energy,
    this.fiber,
    this.fruitsVegetablesLegumes,
    this.proteins,
    this.salt,
    this.saturatedFat,
    this.sugars,
  });

  ProductNutriScoreLevels.fromJSON(Map<String, dynamic> json)
      : energy = json['energy'] != null ? ProductNutriScoreLevel.fromJSON(json['energy']) : null,
        fiber = json['fiber'] != null ? ProductNutriScoreLevel.fromJSON(json['fiber']) : null,
        fruitsVegetablesLegumes = json['fruitsVegetablesLegumes'] != null ? ProductNutriScoreLevel.fromJSON(json['fruitsVegetablesLegumes']) : null,
        proteins = json['proteins'] != null ? ProductNutriScoreLevel.fromJSON(json['proteins']) : null,
        salt = json['salt'] != null ? ProductNutriScoreLevel.fromJSON(json['salt']) : null,
        saturatedFat = json['saturatedFat'] != null ? ProductNutriScoreLevel.fromJSON(json['saturatedFat']) : null,
        sugars = json['sugars'] != null ? ProductNutriScoreLevel.fromJSON(json['sugars']) : null;
}

class ProductNutriScoreLevel {
  final double points;
  final double maxPoints;
  final String unit;
  final double value;
  final ProductNutriScoreLevelType type;

  ProductNutriScoreLevel({
    required this.points,
    required this.maxPoints,
    required this.unit,
    required this.value,
    required this.type,
  });

  ProductNutriScoreLevel.fromJSON(Map<String, dynamic> json)
      : points = (json['points'] as num?)?.toDouble() ?? 0.0,
        maxPoints = (json['maxPoints'] as num?)?.toDouble() ?? 0.0,
        unit = json['unit']?.toString() ?? '',
        value = (json['value'] as num?)?.toDouble() ?? 0.0,
        type = _parseLevelType(json['type'] as String?);

  static ProductNutriScoreLevelType _parseLevelType(String? v) =>
      ProductNutriScoreLevelType.values.firstWhere(
            (e) => e.name == v,
        orElse: () => ProductNutriScoreLevelType.unknown,
      );
}

enum ProductNutriScoreLevelType { positive, negative, unknown }
enum ProductNutriScore { A, B, C, D, E, unknown }
enum ProductNovaScore { group1, group2, group3, group4, unknown }
enum ProductGreenScore { A, APlus, B, C, D, E, F, unknown }

enum ProductAnalysis {
  yes,
  no,
  maybe;

  static ProductAnalysis fromString(String? analysis) {
    return switch (analysis) {
      'yes' => ProductAnalysis.yes,
      'no' => ProductAnalysis.no,
      _ => ProductAnalysis.maybe,
    };
  }
}