import 'package:hive/hive.dart';

part 'processed_image.g.dart';

@HiveType(typeId: 0)
class ProcessedImage extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String originalPath;

  @HiveField(2)
  final String processedPath;

  @HiveField(3)
  final String processingType;

  @HiveField(4)
  final DateTime createdAt;

  @HiveField(5)
  final int fileSize;

  @HiveField(6)
  final Map<String, dynamic>? metadata;

  ProcessedImage({
    required this.id,
    required this.originalPath,
    required this.processedPath,
    required this.processingType,
    required this.createdAt,
    required this.fileSize,
    this.metadata,
  });

  factory ProcessedImage.create({
    required String originalPath,
    required String processedPath,
    required String processingType,
    required int fileSize,
    Map<String, dynamic>? metadata,
  }) {
    return ProcessedImage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      originalPath: originalPath,
      processedPath: processedPath,
      processingType: processingType,
      createdAt: DateTime.now(),
      fileSize: fileSize,
      metadata: metadata,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'originalPath': originalPath,
      'processedPath': processedPath,
      'processingType': processingType,
      'createdAt': createdAt.toIso8601String(),
      'fileSize': fileSize,
      'metadata': metadata,
    };
  }

  factory ProcessedImage.fromJson(Map<String, dynamic> json) {
    return ProcessedImage(
      id: json['id'] as String,
      originalPath: json['originalPath'] as String,
      processedPath: json['processedPath'] as String,
      processingType: json['processingType'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      fileSize: json['fileSize'] as int,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }
}
