import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/auth_provider.dart';
import 'login_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text("Home",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        backgroundColor:  Colors.black87,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),

          // User Info
          ListTile(
            leading: const Icon(
              Icons.account_circle,
              size: 50,
              color: Colors.black54,
            ),
            title: const Text(
              "Logged in as",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            subtitle: Text(
              "${auth.userEmail}",
              style: const TextStyle(
                 fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),

          const Divider(height: 40, thickness: 1),
          const SizedBox(height: 20),

          // Logout
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              "Logout",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            onTap: () async {
              await auth.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
