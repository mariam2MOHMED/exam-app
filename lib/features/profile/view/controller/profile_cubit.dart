 import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:online_exam_app/core/failure/api_results.dart';
import 'package:online_exam_app/features/profile/data/models/request/edit_profile_request.dart';
import 'package:online_exam_app/features/profile/domain/entities/user_entity.dart';
import 'package:online_exam_app/features/profile/view/controller/profile_states.dart';

import '../../domain/use_case/edit_profile_use_case.dart' show EditProfileUseCase;
import '../../domain/use_case/get_profile_use_case.dart';
@injectable
class ProfileCubit extends Cubit<ProfileStates> {
  ProfileCubit(this._getProfileUseCase,this._editProfileUseCase) : super(ProfileStates());
  GetProfileUseCase _getProfileUseCase;
  EditProfileUseCase _editProfileUseCase;
  Future<void>getProfileData(String token) async {
    emit(state.copyWith(
      isLoadingGetUser: true
    ));
    final result=await
    _getProfileUseCase.getProfileData(token);
  switch(result){

    case ApiSuccessResults<UserEntity>():
      emit(state.copyWith(
        isLoadingGetUser: false,
    GetuserEntity: result.data
      ));

    case ApiErrorResults<UserEntity>():
      emit(state.copyWith(
          isLoadingGetUser: false,
        errorMessageGetUser: result.errorMessage
      ));
  }
  }
  Future<void>updateProfile(String token,EditProfileRequest request)
  async {
    emit(state.copyWith(
        isLoadingUpdatetUser: true
    ));
    final result=await
    _editProfileUseCase.editProfileData(token, request);
    switch(result){

      case ApiSuccessResults<UserEntity>():
        emit(state.copyWith(
            isLoadingUpdatetUser: false,
            GetuserEntity: result.data
        ));

      case ApiErrorResults<UserEntity>():
        emit(state.copyWith(
            isLoadingUpdatetUser: false,
            errorMessageUpdateUser: result.errorMessage
        ));
    }
  }
}