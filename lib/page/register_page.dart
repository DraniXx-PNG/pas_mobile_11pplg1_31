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
      appBar: AppBar(title: const Text("Register Page")),
      body: Container(
        margin: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome to our first app",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Center(
                child: Image.asset(
                  'aset/image/sae.jpg',
                  width: 100,
                  height: 100,
                ),
              ),

              const SizedBox(height: 10),
              const Text("Please enter your data to register"),

              const SizedBox(height: 10),
              TextField(
                controller: controller.username,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Username',
                ),
              ),

              const SizedBox(height: 10),
              TextField(
                controller: controller.password,
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                ),
              ),

              const SizedBox(height: 10),
              TextField(
                controller: controller.full_name,
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Full Name',
                ),
              ),

              const SizedBox(height: 10),
              TextField(
                controller: controller.email,
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Email',
                ),
              ),

              const SizedBox(height: 10),

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    controller.register();
                  },
                  child: const Text("Register"),
                ),
              ),

              const SizedBox(height: 10),

              Center(
                child: CustomButton(
                  text: "Login",
                  textColor: Colors.black,
                  onPressed: () {
                    Get.offAllNamed(AppRoutes.login);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}