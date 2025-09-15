import 'package:flutter/material.dart';
import 'package:pizza_and_more/view/widgets/screens/profile/change_password.dart';
import 'package:pizza_and_more/view/widgets/screens/profile/edit_profile.dart';
import 'package:pizza_and_more/view/widgets/screens/profile/notifications_settings.dart';
import 'log_out.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Picture
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(
                        'https://via.placeholder.com/150'),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.blue,
                      child: IconButton(
                        icon: const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 16,
                        ),
                        onPressed: () {
                          _showMessage(context, 'Edit Profile Picture clicked');
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // User Information
            const Text(
              'Josiah Yoshi',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'josiahyoshi@gmail.com',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            // Profile Actions
            _buildActionCard(
              context,
              icon: Icons.person,
              title: 'Edit Profile',
              screen: const EditProfileScreen(),
            ),
            _buildActionCard(
              context,
              icon: Icons.lock,
              title: 'Change Password',
              screen: const ChangePasswordScreen(),
            ),
            _buildActionCard(
              context,
              icon: Icons.notifications,
              title: 'Notification Settings',
              screen: const NotificationSettingsScreen(),
            ),
            _buildActionCard(
              context,
              icon: Icons.logout,
              title: 'Log Out',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LogOut()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(BuildContext context,
      {required IconData icon,
      required String title,
      Widget? screen,
      VoidCallback? onTap}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        onTap: onTap ??
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => screen!),
              );
            },
      ),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
