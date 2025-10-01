import 'package:clean_arch_app/features/posts/presentation/manager/post_cubit.dart';
import 'package:clean_arch_app/features/user/presentation/manager/user_cubit.dart';
import 'package:clean_arch_app/features/user/presentation/screens/user_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/database/cache/cache_helper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  CacheHelper().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => PostCubit()..eitherFailureOrPost(1),
        child: const UserScreen(),
      ),
    );
  }
}