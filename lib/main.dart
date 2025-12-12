import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:just_cloth_exam/cubit/home_cubit.dart';
import 'package:just_cloth_exam/cubit/login_cubit.dart';
import 'package:just_cloth_exam/cubit/onboarding_cubit.dart';
import 'package:just_cloth_exam/router/app_router.dart';

void main() async {
  await GetStorage.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LoginCubit()),
         BlocProvider(create: (context) => HomeCubit()),
          BlocProvider(create: (context) => OnboardingCubit()),
       
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey();
  bool isBottomSheetOpen = false;

  @override
  void initState() {
    super.initState();
    Connectivity().onConnectivityChanged.listen((status) {
      if (status.contains(ConnectivityResult.none)) {
        showModalBottomSheet(
          context: _navigatorKey.currentContext!,
          builder: (context) {
            isBottomSheetOpen = true;
            return Container(
              color: Colors.white,
              height: 500,
              width: double.infinity,
              child: Center(child: Text('No internet')),
            );
          },
        );
      } else {
        if (isBottomSheetOpen == true) {
          Navigator.pop(_navigatorKey.currentContext!);
          isBottomSheetOpen = false;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: '/login',
      navigatorKey: _navigatorKey,
    );
  }
}