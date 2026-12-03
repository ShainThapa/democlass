import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

Future<bool> pickAndUploadPhoto({
  required String uploadUrl,
  String fieldName = 'photo',
  Map<String, String>? extraFields,
  Map<String, String>? headers,
}) async {
  final picker = ImagePicker();
  final XFile? pickedFile = await picker.pickImage(
    source: ImageSource.gallery,
    imageQuality: 85, // Optional compression (0-100)
  );

  if (pickedFile == null) {
    return false; // User cancelled picking
  }

  final uri = Uri.parse(uploadUrl);
  final request = http.MultipartRequest('POST', uri);

  if (headers != null) {
    request.headers.addAll(headers);
  }
  if (extraFields != null) {
    request.fields.addAll(extraFields);
  }

  final file = File(pickedFile.path);
  final multipartFile = await http.MultipartFile.fromPath(
    fieldName,
    file.path,
  );
  request.files.add(multipartFile);

  final streamedResponse = await request.send();
  final response = await http.Response.fromStream(streamedResponse);

  if (response.statusCode >= 200 && response.statusCode < 300) {
    return true;
  } else {
    throw HttpException(
      'Upload failed (${response.statusCode}): ${response.body}',
      uri: uri,
    );
  }
}
