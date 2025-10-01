import 'dart:convert';
import 'package:clean_arch_app/core/database/cache/cache_helper.dart';
import 'package:clean_arch_app/core/errors/exceptions.dart';
import 'package:clean_arch_app/features/user/data/models/user_model.dart';

class UserLocalDataSource {
  final CacheHelper cacheHelper;
  final String key = "cachedUser";

  UserLocalDataSource({required this.cacheHelper});

  cacheUser(UserModel? userModel) async {
    if (userModel != null) {
      cacheHelper.saveData(key: key, value: json.encode(userModel.toJson()));
    }else{
      throw CacheException(errorMessage: "No Internet connection and no cached data available");
    }
  }
  Future<UserModel>getLastUser(){
    final jsonString = cacheHelper.getDataString(key: key);
    if(jsonString!=null){
      return Future.value(UserModel.fromJson(json.decode(jsonString)));
    }else{
      throw CacheException(errorMessage: "No Internet connection and no cached data available");
    }
  }
}
