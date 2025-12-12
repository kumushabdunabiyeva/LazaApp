import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_storage/get_storage.dart';
import 'package:just_cloth_exam/colors/app_colors.dart';
import 'package:just_cloth_exam/cubit/home_cubit.dart';
import 'package:just_cloth_exam/cubit/home_state.dart';
import 'package:just_cloth_exam/cubit/onboarding_cubit.dart';
import 'package:just_cloth_exam/cubit/onboarding_state.dart';
import 'package:just_cloth_exam/model/cloths_model.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  final GlobalKey<ScaffoldState> _scafoldKey = GlobalKey();
  int currentIndex = 0;
  bool isAutoSlide = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scafoldKey,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 5),
          child: CircleAvatar(
            radius: 45,
            backgroundColor: AppColors.grey,
            child: IconButton(
              onPressed: () {
                _scafoldKey.currentState!.openDrawer();
              },
              icon: SvgPicture.asset('assets/icons/menu.svg'),
            ),
          ),
        ),
        backgroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 5),
            child: CircleAvatar(
              radius: 45,
              backgroundColor: AppColors.grey,
              child: SvgPicture.asset('assets/icons/Bag.svg'),
            ),
          ),
        ],
      ),
      drawer: Container(
        alignment: Alignment.center,
        width: MediaQuery.sizeOf(context).width * 0.8,
        color: Colors.white,
        height: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 25),
              CircleAvatar(
                radius: 25,
                backgroundColor: AppColors.grey,
                child: SvgPicture.asset('assets/icons/menu.svg'),
              ),
              SizedBox(height: 25),
              ListTile(
                leading: CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage('assets/images/rasm.png'),
                ),
                title: Text(
                  'Mrh Raju',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  'Verified Profile',
                  style: TextStyle(color: AppColors.darkgrey, fontSize: 10),
                ),
                trailing: Container(
                  height: 32,
                  width: 66,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.grey,
                  ),
                  child: Center(
                    child: Text(
                      '3 Orders',
                      style: TextStyle(color: AppColors.darkgrey),
                    ),
                  ),
                ),
              ),
              SwitchListTile.adaptive(
                activeColor: Colors.green,
                title: Row(
                  children: [
                    SvgPicture.asset('assets/icons/1.svg'),
                    SizedBox(width: 5),
                    Text('Dark Mode', style: TextStyle(color: AppColors.black)),
                  ],
                ),
                value: isAutoSlide,
                onChanged: (v) {
                  isAutoSlide = v;
                  setState(() {});
                },
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/2.svg'),
                  SizedBox(width: 5),
                  Text(
                    'Account Information',
                    style: TextStyle(color: AppColors.black),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/3.svg'),
                  SizedBox(width: 5),
                  Text('Password', style: TextStyle(color: AppColors.black)),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/4.svg'),
                  SizedBox(width: 5),
                  Text('Order', style: TextStyle(color: AppColors.black)),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/5.svg'),
                  SizedBox(width: 5),
                  Text('My Card', style: TextStyle(color: AppColors.black)),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/Heart.svg'),
                  SizedBox(width: 5),
                  Text('Wishlist', style: TextStyle(color: AppColors.black)),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/6.svg'),
                  SizedBox(width: 5),
                  Text('Settings', style: TextStyle(color: AppColors.black)),
                ],
              ),
              SizedBox(height: 125),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/7.svg'),
                  SizedBox(width: 5),
                  Text(
                    'Logout',
                    style: TextStyle(
                      color: AppColors.red,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: SizedBox(
        height: 80,
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeSuccessState) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 15),
                    Text(
                      'Hello',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Welcome to Laza',
                      style: TextStyle(fontSize: 12, color: AppColors.darkgrey),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        SizedBox(
                          width: 400,
                          child: TextField(
                            decoration: InputDecoration(
                              fillColor: AppColors.grey,
                              filled: true,
                              hint: Row(
                                children: [
                                  SizedBox(width: 15),
                                  SvgPicture.asset('assets/icons/search.svg'),
                                  SizedBox(width: 10),
                                  Text(
                                    'Search...',
                                    style: TextStyle(color: AppColors.darkgrey),
                                  ),
                                ],
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: AppColors.purple,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/icons/voice.svg,',
                              height: 25,
                              width: 25,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),
                    Row(
                      children: [
                        Text(
                          'Choose Brand',
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        Spacer(),
                        InkWell(
                          child: Text(
                            'View All',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.darkgrey,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 60,
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: state.icons.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: AppColors.grey,
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 7),
                                  Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: SvgPicture.asset(
                                      state.icons[index]['icon'],
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    state.icons[index]['title'],
                                    style: TextStyle(
                                      color: AppColors.black,
                                      fontSize: 20,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Text(
                          'New Arraival',
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        Spacer(),
                        InkWell(
                          child: Text(
                            'View All',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.darkgrey,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),
                    BlocBuilder<OnboardingCubit, OnboardingState>(
                      builder: (context, state) {
                        return GridView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 25),
                          shrinkWrap: true,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                mainAxisSpacing: 20,
                                crossAxisSpacing: 20,
                                mainAxisExtent: 300,
                                crossAxisCount: 2,
                              ),
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                Container(
                                  height: 203,
                                  width: 160,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        'https://plus.unsplash.com/premium_photo-1675186049366-64a655f8f537?w=700&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8Y2xvdGhlc3xlbnwwfHwwfHx8MA%3D%3D',
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text('nomi'),SizedBox(height: 5),
                                Text('narxi'),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              );
            } else {
              return SizedBox();
            }
          },
        ),
      ),bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: AppColors.purple,
        onTap: (index) {
          print('Index $index');
          currentIndex = index;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/home.svg',
              colorFilter: ColorFilter.mode(
                currentIndex == 0 ? AppColors.purple : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/Heart.svg',
              colorFilter: ColorFilter.mode(
                currentIndex == 1 ? AppColors.purple : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/Bag.svg',
              colorFilter: ColorFilter.mode(
                currentIndex == 2 ? AppColors.purple : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/camera.svg',
              colorFilter: ColorFilter.mode(
                currentIndex == 3 ? AppColors.purple : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}
