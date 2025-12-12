import 'package:flutter/material.dart';
import 'package:just_cloth_exam/colors/app_colors.dart';
import 'package:just_cloth_exam/screens/third_screen.dart';

class ChooseScreen extends StatelessWidget {
  const ChooseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.purple1,
              AppColors.purple2,
              AppColors.purple1,
              AppColors.purple2,
            ],
          ),
        ),
        child: Stack(
          children: [
            Center(child: Image.asset('assets/images/men.png')),
            Positioned(
              bottom: 10,
              left: 70,
              child: Container(
                height: 245,
                width: 360,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 10),
                      Text(
                        'Look Good , Feel Good',
                        style: TextStyle(color: AppColors.black, fontSize: 25),
                      ),
                      SizedBox(height: 15),
                      Text(
                        'Create your individual & unique style and\n look amazing everyday.',
                        style: TextStyle(color: AppColors.darkgrey),
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: [
                          Container(
                            height: 60,
                            width: 152,
                            decoration: BoxDecoration(
                              color: AppColors.grey,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                'Men',
                                style: TextStyle(color: AppColors.darkgrey),
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          Container(
                            height: 60,
                            width: 152,
                            decoration: BoxDecoration(
                              color: AppColors.purple,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                'Women',
                                style: TextStyle(color: AppColors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      InkWell(
                        onTap: (){ Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ThirdScreen(),
                                ),
                              );},
                        child: Text(
                          'Skip',
                          style: TextStyle(color: AppColors.darkgrey),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
