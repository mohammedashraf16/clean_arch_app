import 'dart:convert';
import 'package:clean_arch_app/core/database/cache/cache_helper.dart';
import 'package:clean_arch_app/core/errors/exceptions.dart';
import 'package:clean_arch_app/features/posts/data/models/post_model.dart';

class PostLocalDataSource  {
  final CacheHelper cacheHelper;
  final String key = "cachedPost";
  PostLocalDataSource({required this.cacheHelper});
  cachePost(PostModel? postModel) async {
    if(postModel != null){
      await cacheHelper.saveData(key: key, value: json.encode(postModel.toJson()));
    }else{
      throw CacheException(errorMessage: "No Internet connection");
    }
  }
  Future<PostModel> getLastPosts(){
    final jsonString = cacheHelper.getDataString(key: key);
    if(jsonString != null){
      return Future.value(PostModel.fromJson(json.decode(jsonString)));
    }else{
      throw CacheException(errorMessage: "No Internet connection and no cached data available");
    }
  }
}