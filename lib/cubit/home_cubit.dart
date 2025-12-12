import 'package:bloc/bloc.dart';
import 'package:just_cloth_exam/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeSuccessState());
  
}