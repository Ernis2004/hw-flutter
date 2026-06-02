import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final String name = 'Satoru Gojo';
  final int age = 28;
  final String city = 'Tokyo';
  final String bio = 'Strongest Jujutsu Sorcerer';

  final String interests =
      '• Reading\n'
      '• Sports\n'
      '• Shopping\n'
      '• Traveling\n';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade100,

      appBar: AppBar(
        title: Text(
          'Profile',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
          ),
        ),

        centerTitle: true,
        backgroundColor: Colors.deepPurple,

        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.menu),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage('images/Сатору.jpg'),
            ),

            SizedBox(height: 20),

            Text(
              name,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            SizedBox(height: 10),

            Text(
              'Age: $age',
              style: TextStyle(
                fontSize: 18,
                color: Colors.redAccent,
              ),
            ),

            SizedBox(height: 8),

            Text(
              'City: $city',
              style: TextStyle(
                fontSize: 18,
                color: Colors.teal,
              ),
            ),

            SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                bio,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                ),
              ),
            ),

            SizedBox(height: 20),

            Text(
              'Interests',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                interests,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  color: Colors.indigo,
                ),
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.camera_alt),
                  iconSize: 30,
                  color: Colors.purple,
                ),

                SizedBox(width: 12),

                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.alternate_email),
                  iconSize: 30,
                  color: Colors.blue,
                ),

                SizedBox(width: 12),

                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.videocam),
                  iconSize: 30,
                  color: Colors.red,
                ),
              ],
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {},

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,

                padding: EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 14,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              child: Text(
                'Follow',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}