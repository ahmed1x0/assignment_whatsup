import 'package:assignment_whatsup/core/assets/app_images.dart';
import 'package:assignment_whatsup/home/widgets/input_Field_widget.dart';
import 'package:assignment_whatsup/home/widgets/message_widget.dart';
import 'package:assignment_whatsup/home/widgets/whatsapp_home_screen_appBar.dart';
import 'package:assignment_whatsup/model/message_model.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});
  List<MessageModel> message = [
    MessageModel(message: 'Hello Ahmed !'),
    MessageModel(message: 'Hello!', isSender: true),
    MessageModel(message: 'Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!'),
    MessageModel(message: 'what a Great Content Tp learn Flutter',image:AppImages.routeImage),
    MessageModel(message: 'what a Great Content Tp learn Flutter',isSender: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.backgroundImage),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const WhatsAppHomeScreenAppbar(),
        body: Column(
          children: [
            Expanded(child: ListView.separated(itemBuilder: (context, index)=>MessageWidget(model: message[index]), separatorBuilder: (context, index)=>SizedBox(height: 16,), itemCount: message.length
            ),
            ),
            InputFieldWidget(),
          ],
        ),
      ),
    );
  }
}
