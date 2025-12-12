import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_cloth_exam/cubit/home_state.dart';
import 'package:just_cloth_exam/cubit/onboarding_state.dart';
import 'package:just_cloth_exam/model/cloths_model.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit():super(OnboardingLoadingState()){getCloths();}
  Future<void>getCloths() async{try {
    await Future.delayed(Duration(seconds: 1));
    final result = await rootBundle.loadString('assets/mock/mock_data.json');
    final temp = json.decode(result);
    print('jsonda$temp');final data = ClothsModel.fromJson(temp);
    emit(OnboardingSuccessState(cloths: data));
  } catch (e) {
    emit(OnboardingErrorState());
  }}
}