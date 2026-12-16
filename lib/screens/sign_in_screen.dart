import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _usernameController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  final TextEditingController _namaController =
      TextEditingController();

  String _errorText = '';
  bool _obscurePassword = true;

  // Fungsi Sign Up dengan enkripsi AES
  Future<void> _signUp() async {
    final SharedPreferences prefs =
        await SharedPreferences.getInstance();

    String name = _namaController.text.trim();
    String username = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    // Validasi kolom kosong
    if (name.isEmpty || username.isEmpty || password.isEmpty) {
      setState(() {
        _errorText = 'Semua kolom harus diisi!';
      });
      return;
    }

    // Validasi password
    if (password.length < 8 ||
        !password.contains(RegExp(r'[A-Z]')) ||
        !password.contains(RegExp(r'[a-z]')) ||
        !password.contains(RegExp(r'[0-9]')) ||
        !password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      setState(() {
        _errorText =
            'Minimal 8 karakter, harus ada huruf kapital, '
            'huruf kecil, angka, dan karakter khusus!';
      });
      return;
    }

    try {
      // Membuat Key dan Initialization Vector
      final encrypt.Key key = encrypt.Key.fromLength(32);
      final iv = encrypt.IV.fromLength(16);

      // Membuat encrypter dengan algoritma AES
      final encrypter = encrypt.Encrypter(
        encrypt.AES(key),
      );

      // Mengenkripsi username dan password
      final encryptedUsername = encrypter.encrypt(
        username,
        iv: iv,
      );

      final encryptedPassword = encrypter.encrypt(
        password,
        iv: iv,
      );

      // Simpan data pengguna
      await prefs.setString('fullname', name);

      // Simpan data yang sudah dienkripsi dalam Base64
      await prefs.setString(
        'username',
        encryptedUsername.base64,
      );

      await prefs.setString(
        'password',
        encryptedPassword.base64,
      );

      // Simpan Key dan IV untuk proses dekripsi
      await prefs.setString('key', key.base64);
      await prefs.setString('iv', iv.base64);

      if (!mounted) return;

      setState(() {
        _errorText = '';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sign Up Berhasil!'),
          backgroundColor: Colors.green,
        ),
      );

      // Pindah ke halaman Sign In
      Navigator.pushReplacementNamed(context, '/signin');
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorText = 'Terjadi kesalahan saat mendaftar!';
      });

      debugPrint('Error Sign Up: $e');
    }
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
      appBar: AppBar(
        title: const Text('Sign Up'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Input Nama
                  TextFormField(
                    controller: _namaController,
                    decoration: const InputDecoration(
                      labelText: 'Nama',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Input Username
                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Pengguna',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Input Password
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'Kata Sandi',
                      errorText:
                          _errorText.isNotEmpty ? _errorText : null,
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Tombol Sign Up
                  ElevatedButton(
                    onPressed: _signUp,
                    child: const Text('Sign Up'),
                  ),

                  const SizedBox(height: 10),

                  // Link menuju Sign In
                  RichText(
                    text: TextSpan(
                      text: 'Sudah punya akun? ',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.deepPurple,
                      ),
                      children: [
                        TextSpan(
                          text: 'Login di sini.',
                          style: const TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushReplacementNamed(
                                context,
                                '/signin',
                              );
                            },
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