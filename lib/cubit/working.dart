import 'package:e_vidhya/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/student_service.dart';

class CubitWorking extends Cubit<AllSatates>{
  CubitWorking(): super(InitialState());

  getData() async{
    try{
      emit(DataLoading());
      var response = await Supabase.instance.client.from("students").select();
      var data = await response.map<Student>((e) => Student.fromMap(e)).toList();
      emit(LoadedState(data: data));
    }
    catch(e){
      var response = e;
      emit(ErrorState(error: e.toString()));
    }
  }
}