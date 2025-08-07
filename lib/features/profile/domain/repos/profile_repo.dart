import '../../../../core/failure/api_results.dart';
import '../../data/models/request/edit_profile_request.dart';
import '../entities/user_entity.dart';

abstract interface class ProfileRepo {
  Future<ApiResults<UserEntity>> getProfileData(String token);
  Future<ApiResults<UserEntity>>
  editProfileData(String token,EditProfileRequest request);

}