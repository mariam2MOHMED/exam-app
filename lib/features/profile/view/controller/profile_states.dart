import 'package:online_exam_app/features/profile/domain/entities/user_entity.dart';

class ProfileStates{
  final bool isLoadingGetUser;
   final UserEntity? GetuserEntity;
  final  String? errorMessageGetUser;
  final bool isLoadingUpdatetUser;

  final  String? errorMessageUpdateUser;
   ProfileStates({
  this.isLoadingGetUser = false,
  this.GetuserEntity ,
  this.errorMessageGetUser,
     this.isLoadingUpdatetUser=false,
     this.errorMessageUpdateUser
  });
  ProfileStates copyWith({
    bool? isLoadingGetUser,
    UserEntity? GetuserEntity,
    String? errorMessageGetUser,
     bool? isLoadingUpdatetUser,

      String? errorMessageUpdateUser,
  }) {
    return ProfileStates(
      isLoadingGetUser: isLoadingGetUser ?? this.isLoadingGetUser,
      GetuserEntity: GetuserEntity ?? this.GetuserEntity,
      errorMessageGetUser: errorMessageGetUser ?? this.errorMessageGetUser,

  isLoadingUpdatetUser: isLoadingUpdatetUser ?? this.isLoadingUpdatetUser,
      errorMessageUpdateUser: errorMessageUpdateUser ?? this.errorMessageUpdateUser,
    );

  }
}