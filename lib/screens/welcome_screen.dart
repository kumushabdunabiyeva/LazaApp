import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:just_cloth_exam/colors/app_colors.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _SignScreenState();
}

class _SignScreenState extends State<WelcomeScreen> {
  bool isAutoSlide = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CircleAvatar(
          radius: 45,
          backgroundColor: AppColors.grey,
          child: BackButton(color: AppColors.black),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                Text(
                  'Welcome',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Please enter your data to continue',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkgrey,
                  ),
                ),
                SizedBox(height: 110),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Username',
                    labelStyle: TextStyle(color: AppColors.darkgrey),
                  ),
                ),
                SizedBox(height: 25),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Password',
                    labelStyle: TextStyle(color: AppColors.darkgrey),
                  ),
                ),
                SizedBox(height: 25),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [SizedBox(width: 300,),
                    Text(
                      'Forgot password?',
                      style: TextStyle(color: AppColors.red,fontSize: 18),
                    ),
                  ],
                ),
                SizedBox(height: 90),
                SwitchListTile.adaptive(
                  activeColor: Colors.green,
                  title: Row(
                    children: [
                      SizedBox(width: 5),
                      Text(
                        'Remember me',
                        style: TextStyle(color: AppColors.black, fontSize: 20),
                      ),
                    ],
                  ),
                  value: isAutoSlide,
                  onChanged: (v) {
                    isAutoSlide = v;
                    setState(() {});
                  },
                ),
              ],
            ),
          ),
          Spacer(),
         Text('By connecting your account confirm that you agree \nwith our Term and Condition'),
          SizedBox(height: 20,),
          Container(
            height: 75,
            width: double.infinity,
            color: AppColors.purple,
            child: Center(
              child: InkWell(
                child: Text(
                  'Sign up',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
