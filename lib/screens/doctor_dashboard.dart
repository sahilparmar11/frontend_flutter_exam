import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_exam/core/api_service.dart';
import 'package:flutter_exam/screens/user_list.dart';

class DoctorDashboardScreen extends StatefulWidget {
  DoctorDashboardScreen({super.key});

  @override
  State<DoctorDashboardScreen> createState() => _DoctorDashboardScreenState();
}

class _DoctorDashboardScreenState extends State<DoctorDashboardScreen> {
  ApiService service = ApiService();
  List<dynamic>? queueData;
  bool isLoading = true;

  Future<void> getQueueData() async {
    final data = await service.getRequest("doctor/queue");
    if (mounted) {
      setState(() {
        queueData = data;
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getQueueData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Doctor Dashboard"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : queueData == null
          ? const Center(child: Text("Failed to load data"))
          : Container(
              padding: const EdgeInsets.all(16),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  Map<String, dynamic> user = queueData?[index];

                  return ListTile(
                    title: Text(
                      "Token: ${user['tokenNumber']}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("Name: ${user['patientName']}"),
                    leading: Text("Status: ${user['status']}"),
                  );
                },
                itemCount: queueData?.length,
              ),
            ),
    );
  }
}
