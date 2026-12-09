import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _usernameController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _namaController = TextEditingController();

  String _errorText = '';
  bool _isSignedIn = false;
  bool _obscurePassword = true;

//TODO 1. membuat fungsi _signUp
  void SignUp() async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String name = _namaController.text.trim();
    String username= _usernameController.text.trim();
    String password = _passwordController.text.trim();

    if(password.length<8 || !password.contains(RegExp(r'[A-Z]'))
          || !password.contains(RegExp(r'[a-z]'))
          || !password.contains(RegExp(r'[0-9]'))
          || !password.contains(RegExp(r'[@#$%^&*(),.?":{}|<>]'))
        ){

      setState(() {
        _errorText =
        "Minimal 8 karakter, ada huruf kapital, ada huruf kecil, dan ada karakter khusus";
      });
      return;
    }
    

    // print('Sign Up berhasil');
    // print('Name : $name');
    // print('Nama Pengguna : $username');
    // print('Password : $password');
    prefs.setString('fulname', name);
    prefs.setString('username', username);
    prefs.setString('password', password);

    Navigator.pushReplacementNamed(context, '/signin');

  }

  @override
  void dispose() {
    _namaController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sing In')),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              child: Column(
                // TODO: 4. Atur alignment
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // TODO 5. TextFormField nama pengguna
                  TextFormField(
                    controller: _namaController,
                    decoration: const InputDecoration(
                      labelText: 'Nama ',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Nama pengguna ',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  // TODO 6. TextFormField kata sandi
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Kata Sandi',
                      errorText: _errorText.isNotEmpty ? _errorText : null,
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        }, // diisi setelah jadi Stateful
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                    obscureText: _obscurePassword,
                  ),

                  // TODO 7. ElevatedButton Sign In
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      SignUp();
                    },
                    child: const Text('Sign Up'),
                  ),
                  // TODO: 8. Pasang TextButton Sign Up
                  const SizedBox(height: 10),
                  RichText(
                    text: TextSpan(
                      text: 'Sudah punya akun? ',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.deepPurple,
                      ),
                      children: [
                        TextSpan(
                          text: '(Login) di sini.',
                          style: const TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()..onTap = () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
