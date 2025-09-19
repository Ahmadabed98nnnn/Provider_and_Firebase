import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/features/presentation/pages/home.dart';
import 'package:provider_and_database/features/presentation/providers/auth_provider.dart';
import 'package:provider_and_database/features/presentation/widgets/change_username_body.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_container.dart';

class ChangeUsername extends StatefulWidget {
  const ChangeUsername({super.key});

  @override
  State<ChangeUsername> createState() => _ChangeUsernameState();
}

class _ChangeUsernameState extends State<ChangeUsername> {
  Future<void> updateUsername(String newUsername) async {
    final auth = Provider.of<AuthenticationProvider>(context, listen: false);
    try {
      await auth.changeUsername(newUsername);
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _userController = TextEditingController();
  final FocusNode _userFocus = FocusNode();

  final _userFieldKey = GlobalKey<FormFieldState>();

  @override
  void initState() {
    super.initState();

    _userFocus.addListener(() {
      if (!_userFocus.hasFocus) {
        _userFieldKey.currentState!.validate();
      }
    });
  }

  @override
  void dispose() {
    _userFocus.dispose();
    _userController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      customChild: ChangeUsernameBody(
        formKey: _formKey,
        userController: _userController,
        userFocus: _userFocus,
        userFieldKey: _userFieldKey,
        updateUsername: () async {
          if (_formKey.currentState!.validate()) {
            final user = FirebaseAuth.instance.currentUser;
            if (user != null) {
              try {
                await FirebaseFirestore.instance
                    .collection('users')
                    .doc(user.uid)
                    .update({'username': _userController.text.trim()});
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Username updated successfully"),
                  ),
                );
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Home()),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Error updating username: $e")),
                );
              }
            }
          }
        },
      ),
    );
  }
}
