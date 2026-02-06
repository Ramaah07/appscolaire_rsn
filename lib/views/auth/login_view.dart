import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appscolaire_rsn/viewmodels/auth_viewmodel.dart';
import 'package:appscolaire_rsn/views/home/home_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _attemptLogin(AuthViewModel authVM) async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    // Validation simple : vérifier que l'email contient un @
    if (!email.contains("@")) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Veuillez entrer une adresse email valide"),
        ),
      );
      return;
    }

    bool success = await authVM.login(email, password);
    if (success && authVM.user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeView(studentId: authVM.user!.id)),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Échec de connexion")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final authVM = Provider.of<AuthViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Connexion")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: "Email"),
              keyboardType: TextInputType.text, // ✅ clavier normal
            ),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: "Mot de passe"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Se connecter"),
              onPressed: () => _attemptLogin(authVM),
            ),
          ],
        ),
      ),
    );
  }
}
