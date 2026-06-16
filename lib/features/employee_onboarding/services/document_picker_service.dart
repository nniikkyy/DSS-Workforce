import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:file_selector/file_selector.dart';
import 'package:path/path.dart' as p;

import '../../../core/config/app_config.dart';
import '../../../core/models/picked_document.dart';
import '../../../core/utils/file_utils.dart';

class DocumentPickerService {
  DocumentPickerService({ImagePicker? imagePicker})
    : _imagePicker = imagePicker ?? ImagePicker();

  final ImagePicker _imagePicker;

  Future<PickedDocument?> pickFromCamera(EmployeeDocumentType type) async {
    return _pickImage(type, ImageSource.camera);
  }

  Future<PickedDocument?> pickFromGallery(EmployeeDocumentType type) async {
    return _pickImage(type, ImageSource.gallery);
  }

  Future<PickedDocument?> pickFromFiles(EmployeeDocumentType type) async {
    final file = await openFile(
      acceptedTypeGroups: [
        XTypeGroup(
          label: 'Images and PDFs',
          extensions: const ['jpg', 'jpeg', 'png', 'pdf'],
        ),
      ],
    );

    if (file == null) {
      return null;
    }

    final pickedFile = File(file.path);
    return _finalizePickedFile(
      pickedFile,
      type,
      originalName: p.basename(file.path),
    );
  }

  Future<PickedDocument?> _pickImage(
    EmployeeDocumentType type,
    ImageSource source,
  ) async {
    final picked = await _imagePicker.pickImage(
      source: source,
      imageQuality: 100,
    );
    if (picked == null) {
      return null;
    }

    final file = File(picked.path);
    return _finalizePickedFile(
      file,
      type,
      originalName: p.basename(picked.path),
    );
  }

  Future<PickedDocument> _finalizePickedFile(
    File file,
    EmployeeDocumentType type, {
    required String originalName,
  }) async {
    final extension = p.extension(file.path).toLowerCase();
    File effectiveFile = file;
    var compressed = false;

    if (FileUtils.isImagePath(file.path)) {
      effectiveFile = await FileUtils.compressImageFile(file);
      compressed = true;
    } else if (!FileUtils.isPdfPath(file.path)) {
      throw Exception('Only JPG, PNG, and PDF files are supported');
    }

    final sizeBytes = await effectiveFile.length();
    if (sizeBytes > AppConfig.maxUploadBytes) {
      throw Exception('File size for ${type.label} must be 5 MB or less');
    }

    return PickedDocument(
      type: type,
      filePath: effectiveFile.path,
      fileName: originalName.endsWith(extension)
          ? originalName
          : p.basename(effectiveFile.path),
      sizeBytes: sizeBytes,
      isImage: FileUtils.isImagePath(effectiveFile.path),
      compressed: compressed,
    );
  }
}
