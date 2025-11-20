// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class UserDetailScreen extends StatelessWidget {
  final Map<String, dynamic> userData;
  const UserDetailScreen({
    Key? key,
    required this.userData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // print(userData);
    return Scaffold(
      appBar: AppBar(
        title: Text("User Details"),
      ),
      body: userData['name'] == null ? Center(
        child: Text("Username not found, Can you please try again."),
      ) : Column(
        spacing: 10,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(userData['avatar_url'] ?? ""),
          ),
          Text(userData['name'].toString()),
          Text(userData['bio'].toString()),
          Text("No of public repos: ${userData['public_repos']}")
        ],
      ),
    );
  }
}
