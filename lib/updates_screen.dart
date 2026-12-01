import 'package:flutter/material.dart';

class UpdatesScreen extends StatefulWidget {
  const UpdatesScreen({super.key});

  @override
  State<UpdatesScreen> createState() => _UpdatesScreenState();
}

class _UpdatesScreenState extends State<UpdatesScreen> {
  List<String> channelNames = ['Tech Updates', 'Cricket News', 'Daily News'];

  List<String> channelDescriptions = [
    'Latest technology news and updates',
    'Latest cricket news and updates',
    'Important news from around the world',
  ];

  List<Color> channelColors = [Colors.blue, Colors.green, Colors.orange];
  List<IconData> channelIcons = [
    Icons.phone_android,
    Icons.sports_cricket,
    Icons.newspaper,
  ];
  List<String> channelDates = ['Today', 'Yesterday', '16/09/2026'];
  List<String> followChannelNames = [
    'Fashion Daily',
    'Tech World',
    'Pakistan News',
    'Sports Updates',
  ];

  List<String> followChannelDescriptions = [
    'Latest fashion trends and styles',
    'Technology news and updates',
    'Latest news from Pakistan',
    'Daily sports news and updates',
  ];

  List<IconData> followChannelIcons = [
    Icons.shopping_bag,
    Icons.computer,
    Icons.public,
    Icons.sports,
  ];
  List<bool> isFollowing = [false, false, false, false];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: ListView(
          children: [
            Row(
              children: [
                Text(
                  'Updates',
                  style: TextStyle(color: Colors.white, fontSize: 25),
                ),
                Spacer(),
                Container(
                  width: 180,
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: TextField(
                    style: TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      hintText: 'Search',
                      hintStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                      border: InputBorder.none,
                    ),
                  ),
                ),

                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.search, color: Colors.white),
                ),

                Icon(Icons.more_vert_rounded, color: Colors.white),
              ],
            ),

            SizedBox(height: 18),

            Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Status',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),

            SizedBox(height: 25),

            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                children: [
                  // My Status
                  Container(
                    width: 85,
                    height: 120,
                    margin: EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://www.biosstyle.com/aesthetic-dp-for-instagram/aesthetic-dp-for-instagram-mirror-mood.webp',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 8,
                          left: 8,
                          child: Text(
                            'My Status',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Icon(
                            Icons.add_circle,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Ayesha
                  Container(
                    width: 85,
                    height: 120,
                    margin: EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400',
                        ),
                        fit: BoxFit.contain,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Text(
                          'Ayesha',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Zainab
                  Container(
                    width: 85,
                    height: 120,
                    margin: EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://i.pinimg.com/originals/5d/b8/cd/5db8cd7543ef21dc0261c4acb4267ba8.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Text(
                          'Zainab',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Sana
                  Container(
                    width: 85,
                    height: 120,
                    margin: EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=400',
                        ),
                        fit: BoxFit.contain,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Text(
                          'Sana',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Aqsa
                  Container(
                    width: 85,
                    height: 120,
                    margin: EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://wx3.sinaimg.cn/middle/00845SyCgy1i9qpb9h1ryj30u00u078n.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Text(
                          'Aqsa',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Mama
                  Container(
                    width: 85,
                    height: 120,
                    margin: EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?w=1200&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8b25lJTIwcGVyc29ufGVufDB8fDB8fHww',
                        ),
                        fit: BoxFit.contain,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Text(
                          'Mama',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 27),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Channels',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                Container(
                  width: 77,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 66, 65, 65),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      'Explore',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 4),
            SizedBox(
              height: 200,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: channelNames.length,

                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,

                    leading: CircleAvatar(
                      backgroundColor: Colors.grey[800],
                      child: Icon(
                        channelIcons[index],
                        color: channelColors[index],
                      ),
                    ),
                    title: Text(
                      channelNames[index],
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      channelDescriptions[index],
                      style: TextStyle(color: Colors.grey),
                    ),
                    trailing: Text(
                      channelDates[index],
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    'Find channels to follow',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 63, 62, 62),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.keyboard_arrow_up, color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 15),

            SizedBox(
              height: 200,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: followChannelNames.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: Colors.grey[800],
                      child: Icon(
                        followChannelIcons[index],
                        color: Colors.white,
                      ),
                    ),
                    title: Text(
                      followChannelNames[index],
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      followChannelDescriptions[index],
                      style: TextStyle(color: Colors.grey),
                    ),
                    trailing: GestureDetector(
                      onTap: () {
                        setState(() {
                          isFollowing[index] = !isFollowing[index];
                        });
                      },
                      child: Container(
                        width: 85,
                        height: 32,
                        decoration: BoxDecoration(
                          color: isFollowing[index]
                              ? Colors.grey.shade800
                              : Colors.green,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: Text(
                            isFollowing[index] ? 'Following' : 'Follow',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: 140,
              height: 40,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 24, 24, 24),
                border: Border.all(color: Colors.white12),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.window_rounded, color: Colors.green),
                  SizedBox(width: 4),
                  Text('Explore more', style: TextStyle(color: Colors.green)),
                ],
              ),
            ),
            SizedBox(height: 6),
            Container(
              width: 160,
              height: 40,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 24, 24, 24),
                border: Border.all(color: Colors.white12),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, color: Colors.green),
                  SizedBox(width: 4),
                  Text('Create Channel', style: TextStyle(color: Colors.green)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
