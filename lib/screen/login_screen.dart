
import 'package:firstproject/screen/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/auth_provider.dart';

import 'homeScreen.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final email = TextEditingController();
    final password = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Login"),
      automaticallyImplyLeading: false,),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: email,
              decoration: const InputDecoration(labelText: "Email", enabledBorder: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: password,
              decoration: const InputDecoration(labelText: "Password",
              enabledBorder: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder()),
              obscureText: true,

            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                final auth = Provider.of<AuthProvider>(context, listen: false);
                String? result = await auth.createAcc(password.text, email.text);
                if(result == "success")
                  {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(),));
                  }
                else
                  {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result!)));
                  }
              },
              child: const Text("Login"),
            ),


            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignupPage()),
                );
              },
              child: RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: "Don't have an account? ",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    TextSpan(
                      text: "Sign Up",
                      style: TextStyle(
                        color: Color(0xff2575fc),
                        fontSize: 16,
                          fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}
