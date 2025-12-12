import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:just_cloth_exam/colors/app_colors.dart';
import 'package:just_cloth_exam/screens/choose_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
   super.initState();
   Future.delayed(Duration(seconds: 1)).then((v){
    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>ChooseScreen()) );
   });
 
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: AppColors.lazapurple,
        child: Center(
          child: FadeInUp(
            duration: Duration(milliseconds: 500),
            child: SvgPicture.asset('assets/icons/laza.svg',height: 36,width: 60,)
          ),
        ),
      ),
    );
  }
}
