import 'package:flutter/material.dart';
import '../models/app_user.dart';

class ProfileScreen extends StatelessWidget {
  final AppUser user;
  final VoidCallback onLogout;

  const ProfileScreen({super.key, required this.user, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حسابي')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 16),
          CircleAvatar(
            radius: 40,
            child: Text(user.name.isEmpty ? '?' : user.name[0],
                style: const TextStyle(fontSize: 32)),
          ),
          const SizedBox(height: 12),
          Center(
              child: Text(user.name,
                  style: Theme.of(context).textTheme.titleLarge)),
          const SizedBox(height: 24),
          Card(
            child: Column(
              children: [
                ListTile(
                    leading: const Icon(Icons.phone),
                    title: const Text('رقم الجوال'),
                    subtitle: Text(user.phone)),
                ListTile(
                    leading: const Icon(Icons.badge),
                    title: const Text('نوع الحساب'),
                    subtitle: Text(user.roleLabel)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: onLogout,
            icon: const Icon(Icons.logout),
            label: const Text('تسجيل الخروج'),
          ),
        ],
      ),
    );
  }
}
