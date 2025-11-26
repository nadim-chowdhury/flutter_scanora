import 'dart:io';
import 'package:dio/dio.dart';
import '../../core/constants/app_constants.dart';

/// AI service for image processing operations
class AIService {
  final Dio _dio;

  AIService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: '${AppConstants.baseUrl}/${AppConstants.apiVersion}',
                connectTimeout: AppConstants.apiTimeout,
                receiveTimeout: AppConstants.apiTimeout,
                headers: {
                  'Content-Type': 'application/json',
                  'Accept': 'application/json',
                },
              ),
            );

  /// Remove background from image
  Future<File> removeBackground(File imageFile) async {
    try {
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split('/').last,
        ),
      });

      final response = await _dio.post(
        '/ai/remove-background',
        data: formData,
      );

      // Handle response and return processed image
      // This is a placeholder - implement actual API response handling
      return imageFile;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Enhance photo quality
  Future<File> enhancePhoto(File imageFile, {int enhancementLevel = 5}) async {
    try {
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split('/').last,
        ),
        'level': enhancementLevel,
      });

      final response = await _dio.post(
        '/ai/enhance',
        data: formData,
      );

      // Handle response and return processed image
      return imageFile;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Remove object from image
  Future<File> removeObject(
    File imageFile, {
    required List<Map<String, double>> objectCoordinates,
  }) async {
    try {
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split('/').last,
        ),
        'coordinates': objectCoordinates,
      });

      final response = await _dio.post(
        '/ai/remove-object',
        data: formData,
      );

      return imageFile;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Upscale image
  Future<File> upscaleImage(File imageFile, {int scale = 2}) async {
    try {
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split('/').last,
        ),
        'scale': scale,
      });

      final response = await _dio.post(
        '/ai/upscale',
        data: formData,
      );

      return imageFile;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Create ID photo
  Future<File> createIDPhoto(
    File imageFile, {
    required String photoType,
    required Map<String, double> dimensions,
  }) async {
    try {
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split('/').last,
        ),
        'type': photoType,
        'dimensions': dimensions,
      });

      final response = await _dio.post(
        '/ai/id-photo',
        data: formData,
      );

      return imageFile;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Handle Dio errors
  String _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timeout. Please check your internet connection.';
      case DioExceptionType.badResponse:
        return 'Server error: ${error.response?.statusCode}';
      case DioExceptionType.cancel:
        return 'Request cancelled';
      default:
        return 'An unexpected error occurred';
    }
  }
}
