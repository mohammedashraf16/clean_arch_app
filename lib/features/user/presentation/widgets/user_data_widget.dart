import 'package:clean_arch_app/features/posts/domain/entities/post_entity.dart';
import 'package:clean_arch_app/features/user/domain/entities/user_entity.dart';
import 'package:flutter/material.dart';

class UserData extends StatelessWidget {
  const UserData({super.key, required this.postEntity});
  final PostEntity postEntity;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.person),
          iconColor: Colors.blueAccent,
          title: Text(postEntity.title),
        ),
        ListTile(
          leading: const Icon(Icons.email),
          iconColor: Colors.blueAccent,
          title: Text(postEntity.content),
        ),
        // ListTile(
        //   leading: const Icon(Icons.phone),
        //   iconColor: Colors.blueAccent,
        //   title: Text(user.phone),
        // ),
        // ListTile(
        //   leading: const Icon(Icons.location_city),
        //   iconColor: Colors.blueAccent,
        //   title: Text(user.addressEntity.city),
        // ),
      ],
    );
  }
}