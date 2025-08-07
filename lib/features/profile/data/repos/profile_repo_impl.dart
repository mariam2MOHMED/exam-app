import 'package:injectable/injectable.dart';
import 'package:online_exam_app/core/failure/api_results.dart';
import 'package:online_exam_app/features/profile/data/models/request/edit_profile_request.dart';

import 'package:online_exam_app/features/profile/domain/entities/user_entity.dart';

import '../../domain/repos/profile_repo.dart';
import '../data_source/profile_data_source.dart';
@Injectable(as: ProfileRepo)
class ProfileRepoImpl implements ProfileRepo {
  final ProfileDataSource remoteDataSource;


  ProfileRepoImpl({
    required this.remoteDataSource,
  });
  @override
  Future<ApiResults<UserEntity>>
  getProfileData(String token)async {
    return await remoteDataSource.getProfileData(token);
  }

  @override
  Future<ApiResults<UserEntity>> editProfileData
      (String token, EditProfileRequest request) async{
    return await remoteDataSource.editProfileData(token, request);
  }
}