import 'package:flutter/material.dart';
import 'profile_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Card Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text(
          'โปรไฟล์ของฉัน',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(246, 51, 50, 50),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: const ProfileCard(
              name: 'Thanetphon Amonsayamol',
              position: 'Programmer',
              email: 'jackjagoodbaby@gmail.com',
              phoneNumber: '0992823064',
              imageUrl:
                  'https://scontent.fkdt1-1.fna.fbcdn.net/v/t39.30808-6/260839565_1874741926247305_3986377601879909309_n.jpg?_nc_cat=105&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=Jy2j0NoC3jAQ7kNvwHlsFqn&_nc_oc=Adl3BHv76Ym6cjry23d_r1gBdWt0KbO8y2fDPkG7-tiVPlH0mMDTpoQuBJ7U3XN54gk&_nc_zt=23&_nc_ht=scontent.fkdt1-1.fna&_nc_gid=lQxsBRWKWBAH6uMpprl26Q&oh=00_AffHDW7ggr6vS9JGFKCiE6TxKwGVhHt0a81p_qotV1pp0w&oe=68F8D7C8',
            ),
          ),
        ),
      ),
    );
  }
}
