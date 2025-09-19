import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/features/presentation/pages/login_screen.dart';
import 'package:provider_and_database/features/presentation/providers/auth_provider.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_container.dart';
import 'package:provider_and_database/features/presentation/widgets/home_body.dart';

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
    final auth = Provider.of<AuthenticationProvider>(context, listen: false);
    try {
      await auth.deleteAccount();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      customChild: LayoutBuilder(
        builder: (context, constraints) {
          return HomeBody(
            customConstraints: constraints.maxHeight,
            customText: "Hello, $username",
            deleteFunction: () async {
              await deleteCurrentUser(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          );
        },
      ),
    );
  }
}
