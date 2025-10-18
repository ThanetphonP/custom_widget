import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const InfoRow({Key? key, required this.icon, required this.label})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.teal.shade700, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 15.5, color: Color(0xFF0F172A)),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final String name;
  final String position;
  final String email;
  final String phoneNumber;
  final String imageUrl;

  const ProfileCard({
    Key? key,
    required this.name,
    required this.position,
    required this.email,
    required this.phoneNumber,
    required this.imageUrl,
  }) : super(key: key);

  ImageProvider _img() => imageUrl.startsWith('http')
      ? NetworkImage(imageUrl)
      : FileImage(File(imageUrl)) as ImageProvider;

  @override
  Widget build(BuildContext context) {
    const double headerH = 230;
    const double avatarRadius = 42;
    const double avatarBorder = 4;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.35),
                blurRadius: 30,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF0E87A3), Color(0xFF0D6F83)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),

                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: headerH,
                      child: Stack(
                        fit: StackFit.expand,
                        clipBehavior: Clip.none,
                        children: [
                          ColorFiltered(
                            colorFilter: ColorFilter.mode(
                              Colors.black.withOpacity(0.60),
                              BlendMode.darken,
                            ),
                            child: Image(image: _img(), fit: BoxFit.cover),
                          ),

                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.black.withOpacity(0.10),
                                  Colors.black.withOpacity(0.60),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),

                          Positioned(
                            top: 14,
                            left: 14,
                            child: _roundIcon(
                              Icons.arrow_back_ios_new_rounded,
                              onTap: () =>
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Back pressed'),
                                    ),
                                  ),
                            ),
                          ),

                          // ชื่อ + ตำแหน่ง (ยกขึ้นไปด้านบนด้วย top)
                          Positioned(
                            left: 20,
                            right: 20,
                            top:
                                64, // ปรับเลขนี้เพื่อขยับขึ้น/ลงทั้งชื่อและตำแหน่ง
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name.toUpperCase(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18.5,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  position, // เช่น "Programmer"
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.90),
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 15,
                            child: Center(
                              child: Container(
                                padding: const EdgeInsets.all(avatarBorder),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.28),
                                      blurRadius: 16,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: CircleAvatar(
                                  radius: avatarRadius,
                                  backgroundImage: _img(),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(22),
                          topRight: Radius.circular(22),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 18, 10, 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _skills(),
                            const SizedBox(height: 0),

                            Container(
                              height: 1,
                              color: Colors.grey.withOpacity(0.2),
                              margin: const EdgeInsets.symmetric(vertical: 6),
                            ),
                            const SizedBox(height: 6),

                            InfoRow(icon: Icons.email_outlined, label: email),
                            const SizedBox(height: 10),
                            InfoRow(
                              icon: Icons.phone_android_outlined,
                              label: phoneNumber,
                            ),
                            const SizedBox(height: 18),
                            _actions(context),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _roundIcon(IconData icon, {VoidCallback? onTap}) {
    return Material(
      color: Colors.white.withOpacity(0.15),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(icon, size: 16, color: Colors.white),
        ),
      ),
    );
  }

  Widget _skills() {
    const skills = ['Flutter', 'Dart', 'REST API', 'Firebase'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: skills
          .map(
            (s) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.10),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: Colors.teal.withOpacity(0.25)),
              ),
              child: Text(
                s,
                style: TextStyle(
                  color: Colors.teal.shade800,
                  fontWeight: FontWeight.w700,
                  fontSize: 13.5,
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _actions(BuildContext context) {
    Widget capsule(IconData icon, String label, VoidCallback onTap) {
      return InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: Colors.teal.withOpacity(0.12),
            border: Border.all(color: Colors.teal.withOpacity(0.30)),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.teal.shade800, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: Colors.teal.shade800,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        capsule(Icons.phone, 'โทร', () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('กดปุ่มโทร')));
        }),
        const SizedBox(width: 12),
        capsule(Icons.email_rounded, 'อีเมล', () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('กดปุ่มอีเมล')));
        }),
      ],
    );
  }
}
