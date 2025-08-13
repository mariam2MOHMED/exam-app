import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:online_exam_app/core/common/widgets/loading_animation_widget.dart';
import 'package:online_exam_app/core/di/di.dart';
import 'package:online_exam_app/core/theme/app_colors.dart';
import 'package:online_exam_app/core/theme/styles.dart';
import 'package:online_exam_app/core/utils/app_constants.dart';
import 'package:online_exam_app/features/Auth/presentation/views/widgets/custom_btn_widget.dart';
import 'package:online_exam_app/features/Auth/presentation/views/widgets/custom_txt_field_widget.dart';
import 'package:online_exam_app/features/profile/data/models/request/edit_profile_request.dart';
import 'package:online_exam_app/features/profile/view/controller/profile_cubit.dart';
import 'package:online_exam_app/features/profile/view/controller/profile_states.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = TextEditingController();
    return BlocProvider(
      create: (context) =>
          getIt<ProfileCubit>()..getProfileData(AppConstants.userToken!),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: BlocConsumer<ProfileCubit, ProfileStates>(
          listener: (context, state) {
            // TODO: implement listener
          },
          builder: (context, state) {
            //  var cubit=context.read<ProfileCubit>();
            if (state.isLoadingGetUser == true) {
              return LoadingAnimationComponemt();
            }
            if (state.errorMessageGetUser != null) {
              return Center(child: Text(state.errorMessageGetUser!));
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 24.h),
                Text("Profile", style: Styles.style20),
                SizedBox(height: 24.h),
                Align(
                  alignment: Alignment.center,
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 50.r,
                        backgroundImage:
                        NetworkImage(
                          "https://cdni.iconscout.com/illustration/free/thumb/women-web-developer-with-laptop-2040890-1721886.png",
                        ),
                      ),
                      Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: AppColors.blue[40],
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.camera_alt_outlined,
                            size: 14.sp,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                CustomTxtFieldWidget(
                  hintTxt: "",
                  label: "User Name",
                  controller: TextEditingController(
                    text: state.GetuserEntity!.username ?? "",
                  ),
                ),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Expanded(
                      child: CustomTxtFieldWidget(
                        hintTxt: "",
                        label: "First Name",
                        controller: TextEditingController(
                          text: state.GetuserEntity!.firstName,
                        ),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: CustomTxtFieldWidget(
                        hintTxt: "",
                        label: "Last Name",
                        controller: TextEditingController(
                          text: state.GetuserEntity!.lastName,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                CustomTxtFieldWidget(
                  hintTxt: "",
                  label: "E-mail",
                  controller: TextEditingController(
                    text: state.GetuserEntity!.email,
                  ),
                ),
                SizedBox(height: 16.h),
                CustomTxtFieldWidget(
                  hintTxt: "",
                  label: "Password",
                  controller: TextEditingController(
                    text: state.GetuserEntity!.role,
                  ),
                  isPassword: true,
                ),

                SizedBox(height: 16.h),
                CustomTxtFieldWidget(
                  hintTxt: "",
                  label: "Phone number",
                  controller: TextEditingController(
                    text: state.GetuserEntity!.phone,
                  ),
                ),
                SizedBox(height: 24.h),
                CustomBtnWidget(
                  txt: "Update",
                  onPressed: () {
                    //here is problem
                    context.read<ProfileCubit>().updateProfile(
                      AppConstants.userToken!,
                      EditProfileRequest(lastName: controller.text),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
