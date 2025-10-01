import 'package:clean_arch_app/core/database/api/api_consumer.dart';
import 'package:clean_arch_app/core/database/api/end_points.dart';
import 'package:clean_arch_app/core/params/params.dart';
import 'package:clean_arch_app/features/posts/data/models/post_model.dart';

class PostRemoteDataSource {
  final ApiConsumer apiConsumer;
  PostRemoteDataSource({required this.apiConsumer});
  Future<PostModel> getPost({required PostParams params}) async {
   final response = await apiConsumer.get("${EndPoints.posts}/${params.id}");
   return PostModel.fromJson(response);
  }
}