import 'package:file_selector/file_selector.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UploadService {

  final supabase = Supabase.instance.client;

  Future<void> uploadFile({
    required String courseId,
    required String unitId,
    required String description,
  }) async {

    final user = supabase.auth.currentUser;

    if (user == null) {
      print("User not logged in");
      return;
    }

    final userId = user.id;

    final XFile? file = await openFile();
    if (file == null) return;

    final bytes = await file.readAsBytes();
    final fileName = file.name;

    final path = '$userId/$courseId/$unitId/$fileName';

    print("UPLOAD PATH: $path");

    // 1️⃣ Upload file to Storage
    await supabase.storage
        .from('subjectBucket')
        .uploadBinary(
      path,
      bytes,
      fileOptions: const FileOptions(upsert: true),
    );

    // 2️⃣ Get public URL
    final fileUrl = supabase.storage
        .from('subjectBucket')
        .getPublicUrl(path);

    // 3️⃣ Store record in database
    await supabase.from('uploads').insert({
      'user_id': userId,
      'course_id': courseId,
      'unit_id': unitId,
      'file_name': fileName,
      'file_url': fileUrl,
      'description': description,
      'created_at': DateTime.now().toIso8601String(),
    });
  }
}
