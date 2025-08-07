import 'package:injectable/injectable.dart';
import 'package:online_exam_app/features/profile/data/data_source/profile_data_source.dart';
import 'package:online_exam_app/features/profile/data/models/edit_profile_response/edit_profile_response.dart';
import 'package:online_exam_app/features/profile/domain/entities/user_entity.dart';

import '../../../../core/failure/api_results.dart';
import '../../../Auth/api_layer/api_service/api_service.dart';
import '../models/request/edit_profile_request.dart';
@Injectable(as :ProfileDataSource)
class ProfileDataSourceImpl implements ProfileDataSource{
   ApiService _api;

  ProfileDataSourceImpl( this._api) ;
  @override
  Future<ApiResults<UserEntity>>getProfileData(String token)async {
  try{
    final response=await _api.getProfileData(token);

    return ApiSuccessResults(response.user!.toEntity());
  }catch(error){
    return ApiErrorResults(error.toString());
  }
  }

  @override
  Future<ApiResults<UserEntity>>
  editProfileData(String token, EditProfileRequest request) async{
   try{
     final response=await _api.editProfileData(token, request);
     return ApiSuccessResults(response.user!.toEntity());
   }catch(error){
return ApiErrorResults(error.toString());
   }
  }

}