import 'package:just_cloth_exam/model/cloths_model.dart';

abstract class OnboardingState {
  
}
class OnboardingLoadingState extends OnboardingState {
  
}class OnboardingErrorState extends OnboardingState {
  
}class OnboardingSuccessState extends OnboardingState {
  final ClothsModel cloths;
  OnboardingSuccessState({required this.cloths});
}