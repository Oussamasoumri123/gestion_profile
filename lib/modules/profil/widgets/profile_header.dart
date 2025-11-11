import 'package:flutter/material.dart';
import '../models/user_model.dart';

class ProfileHeader extends StatelessWidget {
  final UserModel user;
  const ProfileHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      color: Colors.transparent,
      child: Column(
        children: [
          CircleAvatar(
            radius: 44,
            backgroundColor: Colors.blue.shade100,
            backgroundImage: user.profileImage != null
                ? NetworkImage(user.profileImage!)
                : null,
            child: user.profileImage == null
                ? Text(
              user.firstName.isNotEmpty ? user.firstName[0] : 'U',
              style: const TextStyle(fontSize: 28, color: Colors.white),
            )
                : null,
          ),
          const SizedBox(height: 12),
          Text(
            user.fullName,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            user.addictionType.isNotEmpty ? user.addictionType : 'Type inconnu',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }
}
