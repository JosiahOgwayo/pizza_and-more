import 'package:flutter/material.dart';
import 'package:pizza_and_more/view/widgets/screens/login.dart';
// ignore: duplicate_import
import 'package:pizza_and_more/view/widgets/screens/login.dart'; // Corrected path to locate the LoginPage

class LogOut extends StatelessWidget {
  const LogOut({super.key});

  void _logOutUser(BuildContext context) {
    // Clear user data (if stored in local storage, SharedPreferences, or similar)
    // Example with SharedPreferences:
    // final prefs = await SharedPreferences.getInstance();
    // await prefs.clear();

    // Navigate to login screen
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
      (route) => false, // Remove all previous routes
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Log Out'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Are you sure you want to log out?',
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () => _logOutUser(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  child: const Text('Log Out'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
