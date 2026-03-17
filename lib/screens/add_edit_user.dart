import 'package:flutter/material.dart';
import 'package:flutter_exam/core/api_service.dart';

class AddEditUser extends StatefulWidget {
  final Map<String, dynamic>? userData;
  const AddEditUser({super.key, this.userData});

  @override
  State<AddEditUser> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditUser> {
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController role = TextEditingController();
  final TextEditingController phone = TextEditingController();

  ApiService service = ApiService();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.userData != null) {
      name.text = widget.userData!['name']?.toString() ?? "";
      email.text = widget.userData!['email']?.toString() ?? "";
      password.text = widget.userData!['password']?.toString() ?? "";
      role.text = widget.userData!['role']?.toString() ?? "";
      phone.text = widget.userData!['phone']?.toString() ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.userData == null ? 'Add User' : 'Edit User'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),

      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            customTextField(name, 'Name'),
            const SizedBox(height: 10),
            customTextField(email, 'Email'),
            const SizedBox(height: 10),
            customTextField(password, 'Password', obscure: true),
            const SizedBox(height: 10),
            customTextField(role, 'Role'),
            const SizedBox(height: 10),
            customTextField(phone, 'Phone Number'),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              onPressed: () async {
                Map<String, dynamic> user = {
                  "name": name.text,
                  "email": email.text,
                  "password": password.text,
                  "role": role.text,
                  "phone": phone.text,
                };

                if (widget.userData != null) {
                  // String id = widget.userData!['id'].toString();
                  // await service.putRequest("admin/users/$id", user);
                } else {
                  await service.postRequest("admin/users", user);
                }
                if (mounted) Navigator.pop(context, true);
              },
              child: Text(
                widget.userData == null ? 'Add User' : 'Update User',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget customTextField(TextEditingController controller, String label, {bool obscure = false}) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}