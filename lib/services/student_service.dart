import 'package:supabase_flutter/supabase_flutter.dart';

/// Student Model
class Student {
  final String id;
  final String name;
  final int phoneNo;
  final DateTime enrolledDate;
  final int fee;
  final String email;
  final int studentClass;
  final String course;

  Student({
    required this.id,
    required this.name,
    required this.phoneNo,
    required this.enrolledDate,
    required this.fee,
    required this.email,
    required this.studentClass,
    required this.course,
  });

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'].toString(),
      name: map['name'] ?? '',
      phoneNo: map['phone_no'] ?? 0,
      enrolledDate: DateTime.parse(map['enrolled_date']),
      fee: map['fee'] ?? 0,
      email: map['email'] ?? '',
      studentClass: map['class'] ?? 0,
      course: map['course'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone_no': phoneNo,
      'enrolled_date': enrolledDate.toIso8601String(),
      'fee': fee,
      'email': email,
      'class': studentClass,
      'course': course,
    };
  }
}

/// Student Service (CRUD)
class StudentService {
  final SupabaseClient _client = Supabase.instance.client;

  /// CREATE
  Future<void> addStudent(Student student) async {
    await _client.from('students').insert(student.toMap());
  }

  /// READ
  Future<List<Student>> getStudents({bool sortByName = false}) async {
    final query = _client.from('students').select();

    final response = sortByName
        ? await query.order('name', ascending: true)
        : await query;

    return response
        .map<Student>((e) => Student.fromMap(e))
        .toList();
  }

  Future<List<Student>> getStudentsSortedByClass({
    bool highestFirst = true,
  }) async {
    final response = await Supabase.instance.client
        .from('students')
        .select()
        .order('class', ascending: !highestFirst);

    return response
        .map<Student>((e) => Student.fromMap(e))
        .toList();
  }

  Future<List<Student>> getStudentsSortedByCourse({
    bool ascending = true,
  }) async {
    final response = await Supabase.instance.client
        .from('students')
        .select()
        .order('course', ascending: ascending);

    return response
        .map<Student>((e) => Student.fromMap(e))
        .toList();
  }

  /// UPDATE
  Future<void> updateStudent(Student student) async {
    await _client
        .from('students')
        .update(student.toMap())
        .eq('id', student.id);
  }

  /// DELETE
  Future<void> deleteStudent(String id) async {
    await _client.from('students').delete().eq('id', id);
  }

}
