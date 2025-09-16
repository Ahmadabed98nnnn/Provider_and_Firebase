import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/change_username.dart';
import 'package:provider_and_database/login_screen.dart';
import 'package:provider_and_database/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String username = "";

  @override
  void initState() {
    super.initState();
    fetchUsername();
  }

  Future<void> fetchUsername() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      if (doc.exists) {
        setState(() {
          username = doc.data()!['username'];
        });
      }
    }
  }

  Future<void> deleteCurrentUser(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        await user.delete();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User deleted successfully")),
        );
        // You might want to navigate to the login screen after deletion
        // Navigator.pushReplacementNamed(context, '/login');
      } on FirebaseAuthException catch (e) {
        if (e.code == 'requires-recent-login') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                "Please log in again before deleting your account.",
              ),
            ),
          );
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Error: ${e.message}")));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      body: Container(
        height: screenHeight,
        width: screenWidth,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              themeProvider.isDark ? const Color(0xFF2C2C2C) : Colors.white,
              themeProvider.isDark ? const Color(0xFF2C2C2C) : Colors.grey,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Hello,$username',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: themeProvider.isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: screenHeight * 0.3),
            SizedBox(
              width: screenWidth * 0.6,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ChangeUsername(),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: themeProvider.isDark ? Colors.white : Colors.black,
                    width: 1.5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Change Username',
                  style: TextStyle(
                    fontSize: 24,
                    color: themeProvider.isDark ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: screenWidth * 0.6,
              child: OutlinedButton(
                onPressed: () {
                  context.read<ThemeProvider>().onDark();
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: themeProvider.isDark ? Colors.white : Colors.black,
                    width: 1.5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Change Theme',
                  style: TextStyle(
                    fontSize: 24,
                    color: themeProvider.isDark ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: screenWidth * 0.6,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: themeProvider.isDark ? Colors.white : Colors.black,
                    width: 1.5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Log Out',
                  style: TextStyle(
                    fontSize: 24,
                    color: themeProvider.isDark ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: screenWidth * 0.6,
              child: OutlinedButton(
                onPressed: () async {
                  await deleteCurrentUser(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: themeProvider.isDark ? Colors.white : Colors.black,
                    width: 1.5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Delete Account',
                  style: TextStyle(
                    fontSize: 24,
                    color: themeProvider.isDark ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
