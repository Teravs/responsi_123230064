import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_view.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  Future<void> logout() async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.remove('isLogin');

    Get.offAll(() => LoginView());

    Future.delayed(
      const Duration(milliseconds: 300),
      () {
        Get.snackbar(
          "Success!",
          "Logged out Successfully",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F2FA),
      appBar: AppBar(
        title: const Text("Profile"),

        actions: [
          IconButton(
            onPressed: () {
              logout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.grey,
                  child: Text(
                    "T",
                    style: TextStyle(
                      fontSize: 40,
                      color: Colors.white,
                    ),
                  ),
            ),

            SizedBox(height: 20),

            Text(
              "Teravs",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            Text("seru asik walau pusing level maksimal semoga nilai aman")
          ],
        ),
        
        
      ),
      
    );
  }
}