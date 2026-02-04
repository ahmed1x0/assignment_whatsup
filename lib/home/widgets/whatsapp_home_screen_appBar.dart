import 'package:assignment_whatsup/core/style/app_style.dart';
import 'package:flutter/material.dart';
import '../../core/assets/app_images.dart';
import '../../core/color/app_colors.dart';

class WhatsAppHomeScreenAppbar extends StatelessWidget implements PreferredSizeWidget{
  const WhatsAppHomeScreenAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return AppBar(
      backgroundColor: AppColors.green,
      leadingWidth:30,
      leading:Icon( Icons.arrow_back_ios_new) ,
      title: Row(
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(AppImages.profileImage),
            radius: 18,
          ),
          SizedBox(width: 20,),
          Text('Ahmed Ibrahim',style:AppStyle.font14BoldWhite),
        ],
      ),
      actions: [
        IconButton(onPressed:(){}, icon: Icon(Icons.call,color:AppColors.white)),
        IconButton(onPressed:(){}, icon: Icon(Icons.video_call,color:AppColors.white)),
        IconButton(onPressed:(){}, icon: Icon(Icons.more_vert,color:AppColors.white)),
      ],

    );
  }
  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(100, 64);

}