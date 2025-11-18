import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_31/controllers/auth_controller.dart';
import 'package:pas_mobile_11pplg1_31/page/register_page.dart';
import 'package:pas_mobile_11pplg1_31/widget/widget_button.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final controller = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Login Page", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const Text(
                "Welcome to our shop app",
                style: TextStyle(
                  fontSize: 17,
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Gambar Cart
              Image.asset(
                'assets/images/cart.png',
                width: 130,
                height: 130,
              ),

              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Please enter your username and password"),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: controller.username,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  labelText: 'Username',
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: controller.password,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  labelText: 'Password',
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    controller.login();
                  },
                  child: const Text(
                    "Login",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  text: "Register",
                  textColor: Colors.black,
                  onPressed: () {
                    Get.to(() => RegisterPage());
                  },
                ),
              ),

              const SizedBox(height: 10),

              TextButton(
                onPressed: () {
                  Get.to(() => RegisterPage());
                },
                child: const Text(
                  "Belum punya akun? Register di sini",
                  style: TextStyle(color: Colors.blue),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
