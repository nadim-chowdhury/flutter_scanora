import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

/// Utility class for image processing operations
class ImageUtils {
  ImageUtils._();

  /// Compress image to reduce file size
  static Future<File> compressImage(
    File imageFile, {
    int quality = 90,
    int? maxWidth,
    int? maxHeight,
  }) async {
    try {
      // Read image
      final bytes = await imageFile.readAsBytes();
      img.Image? image = img.decodeImage(bytes);

      if (image == null) {
        throw Exception('Failed to decode image');
      }

      // Resize if dimensions provided
      if (maxWidth != null || maxHeight != null) {
        image = img.copyResize(
          image,
          width: maxWidth,
          height: maxHeight,
          interpolation: img.Interpolation.linear,
        );
      }

      // Compress
      final compressedBytes = img.encodeJpg(image, quality: quality);

      // Save to temp file
      final tempDir = await getTemporaryDirectory();
      final fileName = path.basename(imageFile.path);
      final compressedFile = File('${tempDir.path}/compressed_$fileName');
      await compressedFile.writeAsBytes(compressedBytes);

      return compressedFile;
    } catch (e) {
      throw Exception('Failed to compress image: $e');
    }
  }

  /// Convert image to different format
  static Future<File> convertFormat(
    File imageFile,
    String targetFormat, {
    int quality = 90,
  }) async {
    try {
      final bytes = await imageFile.readAsBytes();
      img.Image? image = img.decodeImage(bytes);

      if (image == null) {
        throw Exception('Failed to decode image');
      }

      Uint8List convertedBytes;
      String extension;

      switch (targetFormat.toLowerCase()) {
        case 'jpg':
        case 'jpeg':
          convertedBytes = Uint8List.fromList(img.encodeJpg(image, quality: quality));
          extension = 'jpg';
          break;
        case 'png':
          convertedBytes = Uint8List.fromList(img.encodePng(image));
          extension = 'png';
          break;
        case 'webp':
          convertedBytes = Uint8List.fromList(img.encodeJpg(image, quality: quality));
          extension = 'webp';
          break;
        default:
          throw Exception('Unsupported format: $targetFormat');
      }

      final tempDir = await getTemporaryDirectory();
      final fileName = path.basenameWithoutExtension(imageFile.path);
      final convertedFile = File('${tempDir.path}/$fileName.$extension');
      await convertedFile.writeAsBytes(convertedBytes);

      return convertedFile;
    } catch (e) {
      throw Exception('Failed to convert image format: $e');
    }
  }

  /// Get image dimensions
  static Future<Map<String, int>> getImageDimensions(File imageFile) async {
    try {
      final bytes = await imageFile.readAsBytes();
      img.Image? image = img.decodeImage(bytes);

      if (image == null) {
        throw Exception('Failed to decode image');
      }

      return {
        'width': image.width,
        'height': image.height,
      };
    } catch (e) {
      throw Exception('Failed to get image dimensions: $e');
    }
  }

  /// Validate image file
  static bool isValidImageFile(String filePath) {
    final extension = path.extension(filePath).toLowerCase();
    const validExtensions = ['.jpg', '.jpeg', '.png', '.webp'];
    return validExtensions.contains(extension);
  }

  /// Get file size in MB
  static Future<double> getFileSizeMB(File file) async {
    final bytes = await file.length();
    return bytes / (1024 * 1024);
  }

  /// Crop image to square
  static Future<File> cropToSquare(File imageFile) async {
    try {
      final bytes = await imageFile.readAsBytes();
      img.Image? image = img.decodeImage(bytes);

      if (image == null) {
        throw Exception('Failed to decode image');
      }

      final size = image.width < image.height ? image.width : image.height;
      final cropped = img.copyCrop(
        image,
        x: (image.width - size) ~/ 2,
        y: (image.height - size) ~/ 2,
        width: size,
        height: size,
      );

      final croppedBytes = img.encodeJpg(cropped, quality: 90);

      final tempDir = await getTemporaryDirectory();
      final fileName = path.basename(imageFile.path);
      final croppedFile = File('${tempDir.path}/cropped_$fileName');
      await croppedFile.writeAsBytes(croppedBytes);

      return croppedFile;
    } catch (e) {
      throw Exception('Failed to crop image: $e');
    }
  }

  /// Apply blur effect
  static Future<File> applyBlur(File imageFile, {int radius = 10}) async {
    try {
      final bytes = await imageFile.readAsBytes();
      img.Image? image = img.decodeImage(bytes);

      if (image == null) {
        throw Exception('Failed to decode image');
      }

      final blurred = img.gaussianBlur(image, radius: radius);
      final blurredBytes = img.encodeJpg(blurred, quality: 90);

      final tempDir = await getTemporaryDirectory();
      final fileName = path.basename(imageFile.path);
      final blurredFile = File('${tempDir.path}/blurred_$fileName');
      await blurredFile.writeAsBytes(blurredBytes);

      return blurredFile;
    } catch (e) {
      throw Exception('Failed to apply blur: $e');
    }
  }
}
