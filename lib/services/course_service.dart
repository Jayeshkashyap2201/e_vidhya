import 'package:supabase_flutter/supabase_flutter.dart';

class CourseService {
  final supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getUnitFiles({
    required String subject,
    required String unit,
  }) async {
    final userId = supabase.auth.currentUser!.id;

    final response = await supabase
        .from('courses')
        .select()
        .eq('teacher_id', userId)
        .eq('subject', subject)
        .eq('unit', unit);

    return List<Map<String, dynamic>>.from(response);
  }
}
