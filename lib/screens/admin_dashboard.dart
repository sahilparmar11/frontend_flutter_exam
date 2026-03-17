import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_exam/core/api_service.dart';
import 'package:flutter_exam/screens/user_list.dart';

class AdminDashboardScreen extends StatefulWidget {
  AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  ApiService service = ApiService();
  Map<String, dynamic>? clinicData;
  bool isLoading = true;

  Future<void> getClinicData() async {
    final data = await service.getRequest("admin/clinic");
    if (mounted) {
      setState(() {
        clinicData = data;
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getClinicData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          Row(
            children: [
              TextButton(onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => UserList()));
              }, child: Text("Users",style: TextStyle(color: Colors.white),)),
            ],
          )
        ],

      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : clinicData == null
          ? const Center(child: Text("Failed to load data"))
          : Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    clinicData!['name'] ?? 'No Name',
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 5),
                  Text(clinicData!['code'] ?? 'No Code'),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text("Users: ${clinicData!['userCount'] ?? 0}"),
                      Text("Apps: ${clinicData!['appointmentCount'] ?? 0}"),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
