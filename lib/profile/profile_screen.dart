import 'package:flutter/material.dart';

import '../login/login_screen.dart';
import '../managers/user_manager.dart';
import '../models/profile_models.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<ProfileResponse?>? _profileResult;
  final profileManager = UserManager();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    if (profileManager.profileId != null) {
        _profileResult = profileManager.getProfile(profileManager.profileId!);
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: FutureBuilder<ProfileResponse?>(
        future: _profileResult,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Text(snapshot.error.toString());
          }

          if (snapshot.hasData && snapshot.data != null) {
            ProfileResponse profile = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: ListView(
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12),
                      child: Row(
                        children: [
                          Flexible(child: CircleAvatar(child: Icon(Icons.person))),
                          SizedBox(width: 12,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("${profile.firstName} ${profile.lastName}"),
                              Text(profile.studentId),
                              Text(profile.email),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16,),
                  ElevatedButton.icon(
                    onPressed: () async {
                      await profileManager.logout();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.red.shade500),
                    ),
                    label: Text("Log out", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                    icon: Icon(Icons.logout, color: Colors.white,),
                  ),
                ],
              ),
            );
          }

          return Text("No Profile");
        },
      ),
    );
  }
}
