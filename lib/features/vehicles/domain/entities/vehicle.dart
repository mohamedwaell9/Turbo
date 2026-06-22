import 'package:equatable/equatable.dart';

class Vehicle extends Equatable {
  final int makeId;
  final String makeName;
  final int modelId;
  final String modelName;

  const Vehicle({
    required this.makeId,
    required this.makeName,
    required this.modelId,
    required this.modelName,
  });

  @override
  List<Object?> get props => [makeId, modelId, makeName, modelName];
}