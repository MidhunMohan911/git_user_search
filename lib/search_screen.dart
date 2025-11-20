// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sample_app/user_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _userNameController = TextEditingController();

  Future<void> fetchUser() async {
    final username = _userNameController.text.trim();
    final url = Uri.parse("https://api.github.com/users/$username");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("fetched data: ${data}");
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => UserDetailScreen(userData: data),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => SnackBar(content: Text("Failed to load Data")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Github search")),
      body: Column(
        spacing: 20,
        children: [
          TextField(
            decoration: InputDecoration(labelText: "Username"),
            controller: _userNameController,
          ),

          ElevatedButton(onPressed: fetchUser, child: Text("Search user")),
        ],
      ),
    );
  }
}
