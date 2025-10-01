import 'package:clean_arch_app/core/database/api/api_consumer.dart';
import 'package:clean_arch_app/core/database/api/end_points.dart';
import 'package:clean_arch_app/core/params/params.dart';
import 'package:clean_arch_app/features/user/data/models/user_model.dart';

class UserRemoteDataSource{
 final ApiConsumer apiConsumer;

  UserRemoteDataSource({required this.apiConsumer});
  Future<UserModel>getUser(UserParams params)async{
  final response= await apiConsumer.get("${EndPoints.user}/${params.id}");
  return UserModel.fromJson(response);
  }
}