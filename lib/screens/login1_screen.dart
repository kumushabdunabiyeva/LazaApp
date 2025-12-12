import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_cloth_exam/colors/app_colors.dart';
import 'package:just_cloth_exam/cubit/login_cubit.dart';
import 'package:just_cloth_exam/cubit/login_state.dart';
import 'package:just_cloth_exam/screens/onboarding_screen.dart';
import 'package:just_cloth_exam/service/validator_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
   final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }
 bool isAutoSlide = false;
  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginErrorState) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text('Login da xatolik'),
            ),
          );
        } else if (state is LoginLoadingState) {
          showDialog(
            context: context,
            builder:
                (context) => AlertDialog(content: CupertinoActivityIndicator()),
          );
        } else if (state is LoginSuccessState) {
          Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
        }
      },
      child: Scaffold(
      
       appBar: AppBar(
        leading: CircleAvatar(
          radius: 45,
          backgroundColor: AppColors.grey,
          child: BackButton(color: AppColors.black,)
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              children: [
                SizedBox(height: 50),
                Center(
                  child: Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                ),
                SizedBox(height: 110),
                TextFormField(  controller: _usernameController,
                validator: ValidatorService.usernameValidator,
                  decoration: InputDecoration(
                   
                    labelText: 'Username',
                    labelStyle: TextStyle(color: AppColors.darkgrey),
                  ),
                ),SizedBox(height: 25,),   TextFormField( controller: _passwordController,
                validator: ValidatorService.passWordValidator,
                  decoration: InputDecoration(
                   
                    labelText: 'Password',
                    labelStyle: TextStyle(color: AppColors.darkgrey),
                  ),
                ), SizedBox(height: 25,),  TextFormField( controller: _emailController,
                validator: ValidatorService.emailValidator,
                  decoration: InputDecoration(
                   
                    labelText: 'Email Address',
                    labelStyle: TextStyle(color: AppColors.darkgrey),
                  ),
                ),SizedBox(height: 90,), SwitchListTile.adaptive(
                    activeColor: Colors.green,
                    title: Row(
                      children: [
                       
                        SizedBox(width: 5),
                        Text('Remember me', style: TextStyle(color: AppColors.black,fontSize: 20)),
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
          ),  Spacer(),Container(
            height: 75,
            width: double.infinity,
            color: AppColors.purple,
            child: Center(
              child: InkWell(
                child: InkWell(onTap: () {
                   if (_formKey.currentState!.validate() == true) {
              context.read<LoginCubit>().login(
                email: _emailController.text,
                password: _passwordController.text,
              );
            }
                },
                  child: InkWell(onTap: () {
                     Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OnboardingScreen(),
                                ),
                              );
                  },
                    child: Text(
                      'Sign up',
                      style: TextStyle(fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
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