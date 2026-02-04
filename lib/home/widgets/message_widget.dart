import 'package:assignment_whatsup/core/color/app_colors.dart';
import 'package:assignment_whatsup/core/style/app_style.dart';
import 'package:assignment_whatsup/model/message_model.dart';
import 'package:flutter/material.dart';

class MessageWidget extends StatelessWidget {
  final MessageModel model;
  const MessageWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: model.isSender ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          Flexible(
            child: Container(
              constraints:BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7) ,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: model.isSender ? AppColors.gray : AppColors.green,
                borderRadius: BorderRadius.only(
                  bottomLeft: const Radius.circular(16),
                  bottomRight: const Radius.circular(16),
                  topLeft: Radius.circular(model.isSender ? 16 : 0),
                  topRight: Radius.circular(model.isSender ? 0 : 16),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: model.isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  if (model.message != null)
                    Text(model.message!, style: AppStyle.font16BoldWhite),
                  if (model.image != null && model.message != null)
                    const SizedBox(height: 8),
                  if (model.image != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        model.image!,
                        width: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
