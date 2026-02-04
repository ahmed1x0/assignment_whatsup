import 'package:assignment_whatsup/core/style/app_style.dart';
import 'package:flutter/material.dart';
import '../../core/color/app_colors.dart';
class InputFieldWidget extends StatelessWidget {
  const InputFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
              child: TextFormField(
                style: AppStyle.font16BoldWhite,
                cursorColor: AppColors.green,
                decoration: InputDecoration(
                   hintText: "Type a Message ...",
                       hintStyle:AppStyle.font14BoldWhite,
                  prefixIcon: Icon(Icons.camera_alt_outlined,color: AppColors.white,),
                  suffix: Icon(Icons.send_and_archive_rounded,color: AppColors.white,),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40),
                    borderSide: BorderSide(color: AppColors.green,width:1),
                  ),
                  enabledBorder:  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40),
                    borderSide: BorderSide(color: AppColors.green,width:1),
                  ),
                  errorBorder:  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40),
                    borderSide: BorderSide(color: AppColors.green,width:1),
                  ),
                  focusedBorder:  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40),
                    borderSide: BorderSide(color: AppColors.green,width:1),
                  ),
                  focusedErrorBorder:  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40),
                    borderSide: BorderSide(color: AppColors.green,width:1),
                  ),
                ),
              ),
          ),
          SizedBox(width: 8,),
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColors.green,
              foregroundColor: AppColors.white,
              padding: EdgeInsets.all(16),
    ),
            onPressed: (){}, icon: Icon(Icons.mic)
          ),
        ],
      ),
    );
  }
  
}