import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("สมัครสมาชิก")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_errorMessage != null)
                Text(_errorMessage!,
                    style: const TextStyle(color: Colors.red, fontSize: 14)),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "อีเมล"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "กรุณากรอกอีเมล";
                  }
                  if (!value.contains("@")) {
                    return "อีเมลไม่ถูกต้อง";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: "รหัสผ่าน"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "กรุณากรอกรหัสผ่าน";
                  }
                  if (value.length < 6) {
                    return "รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: confirmController,
                obscureText: true,
                decoration: const InputDecoration(labelText: "ยืนยันรหัสผ่าน"),
                validator: (value) {
                  if (value != passwordController.text) {
                    return "รหัสผ่านไม่ตรงกัน";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    try {
                      auth.register(emailController.text, passwordController.text);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const HomeScreen()),
                      );
                    } catch (e) {
                      setState(() {
                        _errorMessage = e.toString().replaceAll("Exception: ", "");
                      });
                    }
                  }
                },
                child: const Text("สมัครสมาชิก"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
