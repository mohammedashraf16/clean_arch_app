import 'package:clean_arch_app/core/database/api/end_points.dart';
import 'package:clean_arch_app/features/user/data/models/address_model.dart';
import 'package:clean_arch_app/features/user/data/models/company_model.dart';
import 'package:clean_arch_app/features/user/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  final String id;
  final String username;
  final String website;
  final CompanyModel companyModel;

  UserModel({
    required this.id,
    required this.username,
    required this.website,
    required this.companyModel,
    required super.name,
    required super.email,
    required super.phone,
    required super.addressEntity,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json[ApiKey.id].toString(),
      username: json[ApiKey.username],
      website: json[ApiKey.website],
      name: json[ApiKey.name],
      email: json[ApiKey.email],
      phone: json[ApiKey.phone],
      companyModel:CompanyModel.fromJson(json[ApiKey.company]) ,
      addressEntity: AddressModel.fromJson(json[ApiKey.address]),
    );
  }
  Map<String,dynamic> toJson(){
    return{
      ApiKey.id:id,
      ApiKey.username:username,
      ApiKey.website:website,
      ApiKey.company:companyModel,
      ApiKey.name:name,
      ApiKey.email:email,
      ApiKey.phone:phone,
      ApiKey.address:addressEntity,
    };
  }
}
