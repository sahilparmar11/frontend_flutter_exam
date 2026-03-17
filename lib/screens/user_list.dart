import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/api_service.dart';
import 'add_edit_user.dart';

class UserList extends StatefulWidget {
  const UserList({super.key});

  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  ApiService service = ApiService();
  List<dynamic>? userData;
  bool isLoading = true;

  Future<void> getUsersData() async {
    final data = await service.getRequest("admin/users");
    if (mounted) {
      setState(() {
        userData = data;
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUsersData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("UserList Page"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () async {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddEditUser()),
              ).then((value) {
                if (value == true) {
                  getUsersData();
                }
              });
            },
            icon: const Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : userData == null || userData!.isEmpty
          ? const Center(child: Text("No users found"))
          : ListView.builder(
              itemCount: userData!.length,
              itemBuilder: (context, index) {
                final user = userData![index];
                return ListTile(
                  title: Text(
                    "Name: ${user['name']}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Email: ${user['email']}"),
                  leading: Text("Role: ${user['role']}"),
                  trailing: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddEditUser(userData: user),
                        ),
                      ).then((value) {
                        if (value == true) {
                          getUsersData();
                        }
                      });
                    },
                    icon: const Icon(Icons.edit),
                  ),
                );
              },
            ),
    );
  }
}
