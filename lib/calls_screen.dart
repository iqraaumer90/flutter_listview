import 'package:flutter/material.dart';
import 'package:flutter_listview/call_model.dart';

class CallsScreen extends StatefulWidget {
  const CallsScreen({super.key});

  @override
  State<CallsScreen> createState() => _CallsScreenState();
}

class _CallsScreenState extends State<CallsScreen> {
  ScrollController scrollController = ScrollController();

  bool isSearch = false;

  final List<CallModel> callList = [
    CallModel(
      name: 'Ayesha',
      time: 'Today, 2:15 PM',
      type: 'Incoming',
      icon: Icon(Icons.call_received),
      color: Colors.green,
      isVideo: true,
      image:
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400',
    ),
    CallModel(
      name: 'Hamza',
      time: 'Yesterday, 8:45 PM',
      type: 'Missed',
      icon: Icon(Icons.call_received),
      color: Colors.red,
      isVideo: false,
      image:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=200&q=80',
    ),
    CallModel(
      name: 'Baba',
      time: 'Yesterday, 5:20 PM',
      type: 'Outgoing',
      icon: Icon(Icons.call_made),
      color: Colors.green,
      isVideo: false,
      image:
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=200&q=80',
    ),
    CallModel(
      name: 'Mama',
      time: 'Monday, 11:10 AM',
      type: 'Missed',
      icon: Icon(Icons.call_received),
      color: Colors.red,
      isVideo: true,
      image:
          'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?auto=format&fit=crop&w=200&q=80',
    ),
    CallModel(
      name: 'Mamo Jaan',
      time: 'Today, 2:15 PM',
      type: 'Incoming',
      icon: Icon(Icons.call_received),
      color: Colors.green,
      isVideo: true,
      image:
          'https://pbs.twimg.com/profile_images/1893911302537437184/UhVkbspT_400x400.jpg',
    ),
    CallModel(
      name: 'Zartasha',
      time: 'Yesterday, 8:45 PM',
      type: 'Missed',
      icon: Icon(Icons.call_received),
      color: Colors.red,
      isVideo: true,
      image:
          'https://wx3.sinaimg.cn/middle/00845SyCgy1i9qpb9h1ryj30u00u078n.jpg',
    ),
    CallModel(
      name: 'Ayeza',
      time: 'Yesterday, 5:20 PM',
      type: 'Outgoing',
      icon: Icon(Icons.call_made),
      color: Colors.green,
      isVideo: false,
      image:
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=200&q=80',
    ),
    CallModel(
      name: 'Fatima',
      time: 'Monday, 11:10 AM',
      type: 'Missed',
      icon: Icon(Icons.call_received),
      color: Colors.red,
      isVideo: false,
      image:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=200&q=80',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: ListView(
        controller: scrollController,
        padding: EdgeInsets.symmetric(vertical: 50, horizontal: 20),
        children: [
          Row(
            children: [
              Text(
                'Calls',
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
              Spacer(),

              isSearch
                  ? Container(
                      width: 160,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade900,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: TextField(
                        style: TextStyle(color: Colors.white),
                        onChanged: (value) {
                          if (value == 'Mamo Jaan') {
                            scrollController.animateTo(
                              750,
                              duration: Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                            );
                          }

                          if (value == 'Ayesha') {
                            scrollController.animateTo(
                              400,
                              duration: Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        decoration: InputDecoration(
                          hintText: 'Search',
                          hintStyle: TextStyle(color: Colors.grey),
                          prefixIcon: Icon(Icons.search, color: Colors.grey),
                          border: InputBorder.none,
                        ),
                      ),
                    )
                  : GestureDetector(
                      onTap: () {
                        setState(() {
                          isSearch = true;
                        });
                      },
                      child: Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade900,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.search_outlined, color: Colors.white),
                      ),
                    ),

              SizedBox(width: 30),

              Icon(Icons.more_vert_rounded, color: Colors.white),
            ],
          ),

          SizedBox(height: 25),

          SizedBox(
            height: 80,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Column(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromARGB(255, 76, 75, 75),
                      ),
                      child: Icon(Icons.call, color: Colors.white),
                    ),
                    SizedBox(height: 5),
                    Text('Call', style: TextStyle(color: Colors.grey)),
                  ],
                ),

                SizedBox(width: 45),

                Column(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromARGB(255, 76, 75, 75),
                      ),
                      child: Icon(Icons.calendar_month, color: Colors.white),
                    ),
                    SizedBox(height: 5),
                    Text('Schedule', style: TextStyle(color: Colors.grey)),
                  ],
                ),

                SizedBox(width: 45),

                Column(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromARGB(255, 76, 75, 75),
                      ),
                      child: Icon(Icons.dialpad, color: Colors.white),
                    ),
                    SizedBox(height: 5),
                    Text('Keypad', style: TextStyle(color: Colors.grey)),
                  ],
                ),

                SizedBox(width: 45),

                Column(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromARGB(255, 76, 75, 75),
                      ),
                      child: Icon(Icons.favorite_border, color: Colors.white),
                    ),
                    SizedBox(height: 5),
                    Text('Favourites', style: TextStyle(color: Colors.grey)),
                  ],
                ),

                SizedBox(width: 45),

                Column(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromARGB(255, 76, 75, 75),
                      ),
                      child: Icon(Icons.link, color: Colors.white),
                    ),
                    SizedBox(height: 5),
                    Text('Call links', style: TextStyle(color: Colors.grey)),
                  ],
                ),

                SizedBox(width: 45),

                Column(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromARGB(255, 76, 75, 75),
                      ),
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    SizedBox(height: 5),
                    Text('Contacts', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 25),

          Text('Recent', style: TextStyle(color: Colors.white, fontSize: 20)),

          SizedBox(height: 10),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(callList[0].image),
            ),
            title: Text(
              callList[0].name,
              style: TextStyle(color: Colors.white),
            ),
            subtitle: Row(
              children: [
                callList[0].icon,
                SizedBox(width: 5),
                Text(callList[0].time, style: TextStyle(color: Colors.grey)),
              ],
            ),
            trailing: Icon(Icons.videocam_outlined, color: Colors.white),
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(callList[1].image),
            ),
            title: Text(callList[1].name, style: TextStyle(color: Colors.red)),
            subtitle: Row(
              children: [
                callList[1].icon,
                SizedBox(width: 5),
                Text(callList[1].time, style: TextStyle(color: Colors.grey)),
              ],
            ),
            trailing: Icon(Icons.call, color: Colors.white),
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(callList[2].image),
            ),
            title: Text(
              callList[2].name,
              style: TextStyle(color: Colors.white),
            ),
            subtitle: Row(
              children: [
                callList[2].icon,
                SizedBox(width: 5),
                Text(callList[2].time, style: TextStyle(color: Colors.grey)),
              ],
            ),
            trailing: Icon(Icons.call, color: Colors.white),
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(callList[3].image),
            ),
            title: Text(callList[3].name, style: TextStyle(color: Colors.red)),
            subtitle: Row(
              children: [
                callList[3].icon,
                SizedBox(width: 5),
                Text(callList[3].time, style: TextStyle(color: Colors.grey)),
              ],
            ),
            trailing: Icon(Icons.videocam_outlined, color: Colors.white),
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(callList[4].image),
            ),
            title: Text(
              callList[4].name,
              style: TextStyle(color: Colors.white),
            ),
            subtitle: Row(
              children: [
                callList[4].icon,
                SizedBox(width: 5),
                Text(callList[4].time, style: TextStyle(color: Colors.grey)),
              ],
            ),
            trailing: Icon(Icons.videocam_outlined, color: Colors.white),
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(callList[5].image),
            ),
            title: Text(callList[5].name, style: TextStyle(color: Colors.red)),
            subtitle: Row(
              children: [
                callList[5].icon,
                SizedBox(width: 5),
                Text(callList[5].time, style: TextStyle(color: Colors.grey)),
              ],
            ),
            trailing: Icon(Icons.videocam_outlined, color: Colors.white),
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(callList[6].image),
            ),
            title: Text(
              callList[6].name,
              style: TextStyle(color: Colors.white),
            ),
            subtitle: Row(
              children: [
                callList[6].icon,
                SizedBox(width: 5),
                Text(callList[6].time, style: TextStyle(color: Colors.grey)),
              ],
            ),
            trailing: Icon(Icons.call, color: Colors.white),
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(callList[7].image),
            ),
            title: Text(callList[7].name, style: TextStyle(color: Colors.red)),
            subtitle: Row(
              children: [
                callList[7].icon,
                SizedBox(width: 5),
                Text(callList[7].time, style: TextStyle(color: Colors.grey)),
              ],
            ),
            trailing: Icon(Icons.call, color: Colors.white),
          ),

          SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Start a call',
                style: TextStyle(color: Colors.white, fontSize: 17),
              ),
              Container(
                width: 77,
                height: 35,
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 66, 65, 65),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text('Hide', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),

          SizedBox(height: 10),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 23,
              backgroundImage: NetworkImage(callList[0].image),
            ),
            title: Text(
              callList[0].name,
              style: TextStyle(color: Colors.white),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.videocam_outlined, color: Colors.white),
                SizedBox(width: 28),
                Icon(Icons.call_outlined, color: Colors.white),
              ],
            ),
          ),

          SizedBox(height: 10),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 23,
              backgroundImage: NetworkImage(callList[1].image),
            ),
            title: Text(
              callList[1].name,
              style: TextStyle(color: Colors.white),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.videocam_outlined, color: Colors.white),
                SizedBox(width: 28),
                Icon(Icons.call_outlined, color: Colors.white),
              ],
            ),
          ),

          SizedBox(height: 10),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 23,
              backgroundImage: NetworkImage(callList[2].image),
            ),
            title: Text(
              callList[2].name,
              style: TextStyle(color: Colors.white),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.videocam_outlined, color: Colors.white),
                SizedBox(width: 28),
                Icon(Icons.call_outlined, color: Colors.white),
              ],
            ),
          ),

          SizedBox(height: 10),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 23,
              backgroundImage: NetworkImage(callList[3].image),
            ),
            title: Text(
              callList[3].name,
              style: TextStyle(color: Colors.white),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.videocam_outlined, color: Colors.white),
                SizedBox(width: 28),
                Icon(Icons.call_outlined, color: Colors.white),
              ],
            ),
          ),

          SizedBox(height: 10),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 23,
              backgroundImage: NetworkImage(callList[4].image),
            ),
            title: Text(
              callList[4].name,
              style: TextStyle(color: Colors.white),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.videocam_outlined, color: Colors.white),
                SizedBox(width: 28),
                Icon(Icons.call_outlined, color: Colors.white),
              ],
            ),
          ),

          SizedBox(height: 10),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 23,
              backgroundImage: NetworkImage(callList[5].image),
            ),
            title: Text(
              callList[5].name,
              style: TextStyle(color: Colors.white),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.videocam_outlined, color: Colors.white),
                SizedBox(width: 28),
                Icon(Icons.call_outlined, color: Colors.white),
              ],
            ),
          ),

          SizedBox(height: 10),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 23,
              backgroundImage: NetworkImage(callList[6].image),
            ),
            title: Text(
              callList[6].name,
              style: TextStyle(color: Colors.white),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.videocam_outlined, color: Colors.white),
                SizedBox(width: 28),
                Icon(Icons.call_outlined, color: Colors.white),
              ],
            ),
          ),

          SizedBox(height: 10),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              radius: 23,
              backgroundImage: NetworkImage(callList[7].image),
            ),
            title: Text(
              callList[7].name,
              style: TextStyle(color: Colors.white),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.videocam_outlined, color: Colors.white),
                SizedBox(width: 28),
                Icon(Icons.call_outlined, color: Colors.white),
              ],
            ),
          ),

          SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_outline_rounded, color: Colors.grey, size: 13),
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
        ],
      ),
    );
  }
}
