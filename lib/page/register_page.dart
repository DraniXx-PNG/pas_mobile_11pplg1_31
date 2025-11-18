import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_31/controllers/auth_controller.dart';
import 'package:pas_mobile_11pplg1_31/routes/routes.dart';
import 'package:pas_mobile_11pplg1_31/widget/widget_button.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final controller = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // background putih
      appBar: AppBar(
        backgroundColor: Colors.blue, // AppBar biru
        title: const Text(
          "Register Page",
          style: TextStyle(color: Colors.white), // teks putih
        ),
        iconTheme: const IconThemeData(color: Colors.white), // icon AppBar putih
      ),

      body: Container(
        margin: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome to our first app",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blue, // biru
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Center(
                child: Image.asset(
                  'aset/image/sae.jpg',
                  width: 100,
                  height: 100,
                ),
              ),

              const SizedBox(height: 20),
              const Text(
                "Please enter your data to register",
                style: TextStyle(color: Colors.black87),
              ),

              const SizedBox(height: 10),

              // INPUT — ubah warna outline jadi biru
              TextField(
                controller: controller.username,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: controller.password,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: controller.full_name,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: controller.email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, 
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  onPressed: () {
                    Get.offAllNamed(AppRoutes.login);
                  },
                  child: const Text("Login"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
