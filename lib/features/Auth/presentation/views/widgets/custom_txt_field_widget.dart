import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:online_exam_app/core/theme/app_colors.dart';
import 'package:online_exam_app/core/theme/styles.dart';

class CustomTxtFieldWidget extends StatefulWidget {
  TextEditingController controller;
  final String hintTxt;
  final String label;
bool isSearch;
bool isPassword;
  void Function(String)?onChanged;
  String? Function(String?)? validator;
   CustomTxtFieldWidget({super.key,
     required this.hintTxt,
     this.isSearch=false,
     required this.label,
     this.onChanged,
     required this.controller ,
      this.validator,
     this.isPassword=false
   });

  @override
  State<CustomTxtFieldWidget> createState() => _CustomTxtFieldWidgetState();
}

class _CustomTxtFieldWidgetState extends State<CustomTxtFieldWidget> {
 bool obsecure=false;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obsecure,
      controller: widget.controller,
      validator: widget.validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
onChanged: widget.onChanged,

obscuringCharacter: "*",
      decoration: InputDecoration(
        label: Text(widget.label,style: Styles.style12,),
suffixIcon: widget.isPassword==true?GestureDetector(
  onTap: (){
    obsecure=!obsecure;
    setState(() {

    });
  },
  child: Align(
    alignment: Alignment.centerRight,
    child: Text("Change  ",
      style: Styles.style12.copyWith(
      color: AppColors.blue,fontWeight: FontWeight.bold
    ),),
  ),
):null,
prefixIcon: widget.isSearch?Icon(Icons.search,color: Colors.grey,):null,
        hintText: widget.hintTxt,
        hintStyle: Styles.style14,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4.r),
          borderSide: BorderSide(
            color: AppColors.gray)
        ),
        focusedBorder:  OutlineInputBorder(
      borderRadius: BorderRadius.circular(4.r),
        borderSide: BorderSide(
            color: AppColors.gray
        )
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4.r),
        borderSide: BorderSide(
            color: AppColors.red
        )
    ),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.r),
            borderSide: BorderSide(
                color: AppColors.red
            )
        )
      ),
    );
  }
}
