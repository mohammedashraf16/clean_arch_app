import 'package:clean_arch_app/features/posts/presentation/manager/post_cubit.dart';
import 'package:clean_arch_app/features/user/presentation/manager/user_cubit.dart';
import 'package:clean_arch_app/features/user/presentation/widgets/custom_search_bar.dart';
import 'package:clean_arch_app/features/user/presentation/widgets/landing_widget.dart';
import 'package:clean_arch_app/features/user/presentation/widgets/user_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PostCubit, PostState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          body: state is GetPostSuccess
              ? ListView(
            children: [
              const LandingWidget(),
              UserData(postEntity: state.postEntity),
              const CustomSearchBar(),
            ],
          )
              : state is GetPostFailure
              ? Text(state.errorMessage)
              : const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}