import 'package:flutter/material.dart';
import 'package:flutter_listview/chat_model.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  ScrollController scrollController = ScrollController();

  List<ChatModel> chats = [
    ChatModel(
      name: 'Mamaa',
      message: 'Ghar kab aana h?',
      time: '1:05 PM',
      image:
          'https://www.biosstyle.com/aesthetic-dp-for-instagram/aesthetic-dp-for-instagram-mirror-mood.webp',
      unread: 0,
    ),
    ChatModel(
      name: '+92 303 9602098(You)',
      message: 'Photo',
      time: '1: 20 AM',
      image:
          'https://i.pinimg.com/originals/5d/b8/cd/5db8cd7543ef21dc0261c4acb4267ba8.jpg',
      unread: 0,
    ),

    ChatModel(
      name: 'Zainab',
      message: 'Hey! Ksi ho Zainab? IMYSMM.',
      time: '5:42 PM',
      image:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400',
      unread: 3,
    ),

    ChatModel(
      name: 'Ahmed',
      message: 'Open the gate',
      time: '4:20 PM',
      image:
          'https://pbs.twimg.com/profile_images/1893911302537437184/UhVkbspT_400x400.jpg',
      unread: 1,
    ),

    ChatModel(
      name: 'Ayesha',
      message: '✓ Where?? Jaldi aa jao..',
      time: '5:15 PM',
      image:
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400',
      unread: 0,
    ),

    ChatModel(
      name: 'Areeba ',
      message: 'Hey! Are you free today?',
      time: '5:42 PM',
      image:
          'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=400',
      unread: 2,
    ),

    ChatModel(
      name: ' Ayeza',
      message: 'See you tomorrow!',
      time: '4:35 PM',
      image:
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400',
      unread: 0,
    ),

    ChatModel(
      name: 'Family Group',
      message: 'Kashif: Hello',
      time: '3:20 PM',
      image:
          'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=400',
      unread: 5,
    ),

    ChatModel(
      name: 'Zartashaa',
      message: 'Jab mra lec start ho jy bta dna.',
      time: '2:45 PM',
      image:
          'https://wx3.sinaimg.cn/middle/00845SyCgy1i9qpb9h1ryj30u00u078n.jpg',
      unread: 1,
    ),

    ChatModel(
      name: 'Flutter Developers',
      message: 'New project discussion',
      time: '1:30 PM',
      image:
          'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=400',
      unread: 8,
    ),

    ChatModel(
      name: 'Bilal ',
      message: '🎙️ Voice message(1:25)',
      time: '12:15 PM',
      image:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
      unread: 0,
    ),

    ChatModel(
      name: 'Junaid Bro',
      message: '...',
      time: '11:40 AM',
      image:
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400',
      unread: 3,
    ),

    ChatModel(
      name: 'University Friends',
      message: 'Anyone coming tomorrow?',
      time: '10:25 AM',
      image:
          'https://images.unsplash.com/photo-1529390079861-591de354faf5?w=400',
      unread: 12,
    ),

    ChatModel(
      name: 'Abdullah ',
      message: 'Okay, sounds good.',
      time: 'Yesterday',
      image:
          'https://images.unsplash.com/photo-1501196354995-cbb51c65aaea?w=400',
      unread: 0,
    ),

    ChatModel(
      name: 'Aqsaa',
      message: 'Check your messages.',
      time: 'Yesterday',
      image: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400',
      unread: 1,
    ),

    ChatModel(
      name: 'Project Team',
      message: 'The meeting starts at 6 PM.',
      time: 'Yesterday',
      image:
          'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=400',
      unread: 4,
    ),

    ChatModel(
      name: 'Eman ',
      message: '⦸ Call log was deleted',
      time: 'Monday',
      image:
          'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=400',
      unread: 0,
    ),

    ChatModel(
      name: 'Flutter Group',
      message: 'New message',
      time: '16/09/2026',
      image:
          'https://images.unsplash.com/photo-1521737711867-e3b97375f902?w=400',
      unread: 5,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 50, horizontal: 20),
        // TOP HEADER...
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  '𝗪𝗵𝗮𝘁𝘀𝗔𝗽𝗽',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Spacer(),
                Icon(Icons.camera_alt_outlined, color: Colors.white),

                SizedBox(width: 30),
                Icon(Icons.more_vert_rounded, color: Colors.white),
              ],
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius: BorderRadius.circular(25),
              ),

              child: Row(
                children: [
                  SizedBox(width: 15),
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      style: TextStyle(color: Colors.white),
                      onChanged: (value) {
                        if (value == 'Eman') {
                          scrollController.animateTo(
                            800,
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        }
                        if (value == 'Ayeza') {
                          scrollController.animateTo(
                            400,
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                      decoration: InputDecoration(
                        hintText: 'Ask Meta AI or Search',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            SizedBox(
              height: 35,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 28, 48, 29),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: const Color.fromARGB(255, 211, 227, 192),
                      ),
                    ),
                    child: Text(
                      'All',
                      style: TextStyle(color: Colors.green, fontSize: 14),
                    ),
                  ),

                  SizedBox(width: 15),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade900,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Text(
                      'Unread',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),

                  SizedBox(width: 15),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade900,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Text(
                      'Favorites',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                  SizedBox(width: 10),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade900,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Text(
                      'Groups',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                  SizedBox(width: 10),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade900,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Text(
                      '+',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: chats.length + 1,
                itemBuilder: (context, index) {
                  if (index == chats.length) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock_outline_rounded,
                            color: Colors.grey,
                            size: 13,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Your personal messages are',
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'end-to-end encrypted',
                            style: TextStyle(color: Colors.green, fontSize: 13),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListTile(
                    contentPadding: EdgeInsets.symmetric(vertical: 5),

                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(chats[index].image),
                    ),

                    title: Text(
                      chats[index].name,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    subtitle: Text(
                      chats[index].message,
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),

                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          chats[index].time,
                          style: TextStyle(
                            color: chats[index].unread > 0
                                ? Colors.green
                                : Colors.grey,
                            fontSize: 12,
                          ),
                        ),

                        SizedBox(height: 6),

                        if (chats[index].unread > 0)
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: Colors.green,
                            child: Text(
                              chats[index].unread.toString(),
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
