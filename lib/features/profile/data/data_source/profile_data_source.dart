import 'package:online_exam_app/features/profile/data/models/edit_profile_response/edit_profile_response.dart';
import 'package:online_exam_app/features/profile/data/models/request/edit_profile_request.dart';

import '../../../../core/failure/api_results.dart';
import '../../domain/entities/user_entity.dart' show UserEntity;

abstract interface class ProfileDataSource{
  Future<ApiResults<UserEntity>>
  getProfileData(String token);
  Future<ApiResults<UserEntity>>
  editProfileData(String token,EditProfileRequest request);
}