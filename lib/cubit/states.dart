import 'package:e_vidhya/services/student_service.dart';

abstract class AllSatates{

}
class InitialState extends AllSatates{

}
class DataLoading extends AllSatates{

}
class LoadedState extends AllSatates{
 late var data;
 LoadedState({required this.data});
}
class ErrorState extends AllSatates{
 late String error;
 ErrorState({required this.error});
}