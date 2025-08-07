import 'package:injectable/injectable.dart';
import 'package:online_exam_app/core/failure/api_results.dart' show ApiResults;
import 'package:online_exam_app/features/profile/domain/repos/profile_repo.dart';

import '../entities/user_entity.dart';
@injectable
class GetProfileUseCase{
   ProfileRepo _profileRepository;

  GetProfileUseCase(this._profileRepository);

  Future<ApiResults<UserEntity>> getProfileData(String token) async {
    return await _profileRepository.getProfileData(token);
  }
}