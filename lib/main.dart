import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  // membuat State
  _LoginPageState createState () => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // global key
  final _formKey = GlobalKey<FormState>();
  //  controller untuk username
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // function Login
  void login(){
    if (_formKey.currentState!.validate()) {
      String username = usernameController.text;
      String password = passwordController.text;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login Berhasil: $username denganagnipassword $password")));

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(username: username),
        )
      );
    }
  }

  // widget builder
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Halaman Login",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: .bold
           ),
          ),
          backgroundColor: Colors.blueAccent,
        ),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    labelText: "Username",
                    border: OutlineInputBorder()
                  ),
                  controller: usernameController,
                  validator: (value) {
                    // kodisi 1
                    if (value == null || value.isEmpty){
                      return "Username tidak boleh kosong";
                    } else if (value.length < 4) {
                      return "Username tidak boleh kurang dari 4 karakter";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16,),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder()
                  ),
                  controller: passwordController,
                  validator: (value) {
                    // kodisi 1
                    if (value == null || value.isEmpty){
                      return "Password tidak boleh kosong";
                    } else if (value.length < 4) {
                      return "Password tidak boleh kurang dari 4 karakter";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  child: Text("Masuk"),
                  onPressed: login,
                )
              ],
            ),
          ),
        ),
    );
  }
}