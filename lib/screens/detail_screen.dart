import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:just_cloth_exam/colors/app_colors.dart';
import 'package:just_cloth_exam/model/cloths_model.dart';
import 'package:just_cloth_exam/screens/onboarding_screen.dart';
import 'package:just_cloth_exam/screens/splash_screen.dart';
import 'package:just_cloth_exam/screens/third_screen.dart';
import 'package:just_cloth_exam/screens/welcome_screen.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: CircleAvatar(
            radius: 45,
            backgroundColor: Colors.white,
            child: BackButton(color: Colors.black),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CircleAvatar(
              radius: 45,
              backgroundColor: Colors.white,
              child: SvgPicture.asset('assets/icons/Bag.svg'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 350,
              child: Image.network('src'),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Cloths name',
                        style: TextStyle(color: AppColors.darkgrey),
                      ),
                      Spacer(),
                      Text('Price', style: TextStyle(color: AppColors.darkgrey)),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        'zara',
                        style: TextStyle(color: AppColors.black, fontSize: 22),
                      ),
                      Spacer(),
                      Text(
                        '15\$',
                        style: TextStyle(color: AppColors.black, fontSize: 22),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        'Size',
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      Text(
                        'Size Guide',
                        style: TextStyle(color: AppColors.darkgrey, fontSize: 17),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          color: AppColors.grey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            'S',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 5),
                      Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          color: AppColors.grey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            'M',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 5),
                      Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          color: AppColors.grey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            'L',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 5),
                      Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          color: AppColors.grey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            'XL',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 5),
                      Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          color: AppColors.grey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            '2XL',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Description',
                    style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'The Nike Throwback Pullover Hoodie is made \nfrom premium French terry fabric that blends a \nperformance feel with Read More..',
                    style: TextStyle(
                      color: AppColors.darkgrey,
                     
                    ),
                  ),SizedBox(height: 20,), Text(
                    'Phone number',
                    style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),SizedBox(height: 10,), Text(
                    '+998 52 451 78 44',
                    style: TextStyle(
                      color: AppColors.darkgrey,
                     
                    ),
                  ),
                ],
              ),
            ),Container(
            height: 75,
            width: double.infinity,
            color: AppColors.purple,
            child: Center(
              child: InkWell(onTap: () {
                 
              },
                child: Text(
                  'Create an Account',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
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
