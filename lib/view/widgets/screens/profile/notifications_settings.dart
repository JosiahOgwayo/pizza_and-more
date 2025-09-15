import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  _NotificationSettingsScreenState createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool emailNotifications = true;
  bool pushNotifications = false;

  void toggleEmailNotifications(bool value) {
    setState(() {
      emailNotifications = value;
    });

    // Simulate backend call
    Future.delayed(const Duration(milliseconds: 500), () {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(value
              ? 'Email Notifications Enabled'
              : 'Email Notifications Disabled'),
        ),
      );
    });
  }

  void togglePushNotifications(bool value) {
    setState(() {
      pushNotifications = value;
    });

    // Simulate backend call
    Future.delayed(const Duration(milliseconds: 500), () {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(value
              ? 'Push Notifications Enabled'
              : 'Push Notifications Disabled'),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Settings'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Email Notifications'),
              value: emailNotifications,
              onChanged: toggleEmailNotifications,
            ),
            SwitchListTile(
              title: const Text('Push Notifications'),
              value: pushNotifications,
              onChanged: togglePushNotifications,
            ),
          ],
        ),
      ),
    );
  }
}
