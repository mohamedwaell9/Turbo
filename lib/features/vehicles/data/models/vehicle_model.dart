import 'package:turbo/features/vehicles/domain/entities/vehicle.dart';

class VehicleModel extends Vehicle {
  const VehicleModel({
    required super.makeId,
    required super.makeName,
    required super.modelId,
    required super.modelName,
  });

  // تحويل الـ JSON اللي جاي من الـ API لـ Model
  factory VehicleModel.fromJson(Map<String, dynamic> json) {
    return VehicleModel(
      makeId: json['Make_ID'] ?? 0,
      makeName: json['Make_Name'] ?? '',
      modelId: json['Model_ID'] ?? 0,
      modelName: json['Model_Name'] ?? '',
    );
  }

  // تحويل الـ Model لـ JSON (لو هنسيفه في الكاش أو الـ Hive)
  Map<String, dynamic> toJson() {
    return {
      'Make_ID': makeId,
      'Make_Name': makeName,
      'Model_ID': modelId,
      'Model_Name': modelName,
    };
  }
}