import 'package:injectable/injectable.dart';
import 'package:online_exam_app/features/profile/data/models/request/edit_profile_request.dart';

import '../../../../core/failure/api_results.dart' show ApiResults;
import '../entities/user_entity.dart';
import '../repos/profile_repo.dart';
@injectable
class EditProfileUseCase {
  final ProfileRepo _profileRepository;

  EditProfileUseCase(this._profileRepository);


  Future<ApiResults<UserEntity>> editProfileData(
      String token, EditProfileRequest request) async {
    return await _profileRepository.editProfileData(token, request);
  }
}