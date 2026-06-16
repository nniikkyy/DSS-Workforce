import 'dart:io';

import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class FileUtils {
  static bool isImagePath(String filePath) {
    final extension = p.extension(filePath).toLowerCase();
    return extension == '.jpg' || extension == '.jpeg' || extension == '.png';
  }

  static bool isPdfPath(String filePath) {
    return p.extension(filePath).toLowerCase() == '.pdf';
  }

  static Future<File> compressImageFile(
    File file, {
    int maxWidth = 1600,
    int maxHeight = 1600,
    int quality = 80,
  }) async {
    final inputBytes = await file.readAsBytes();
    final decoded = img.decodeImage(inputBytes);
    if (decoded == null) {
      return file;
    }

    final resized = img.copyResize(
      decoded,
      width: decoded.width > maxWidth ? maxWidth : null,
      height: decoded.height > maxHeight ? maxHeight : null,
    );

    final compressedBytes = img.encodeJpg(resized, quality: quality);
    final tempDir = await getTemporaryDirectory();
    final fileName = '${p.basenameWithoutExtension(file.path)}_compressed.jpg';
    final output = File(p.join(tempDir.path, fileName));
    await output.writeAsBytes(compressedBytes, flush: true);
    return output;
  }
}
