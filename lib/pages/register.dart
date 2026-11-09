import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile.dart';

class RegisterPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isAccept = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          title: const Text('Daftar'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    'Selamat Datang',
                    style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('Hi, silakan buat akun terlebih dahulu'),
                ],
              ),
              SizedBox(height: 24),
              SizedBox(
                height: 165,
                child: Image.network(
                  'https://static.vecteezy.com/system/resources/thumbnails/003/689/228/small_2x/online-registration-or-sign-up-login-for-account-on-smartphone-app-user-interface-with-secure-password-mobile-application-for-ui-web-banner-access-cartoon-people-illustration-vector.jpg',
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 24),
              RegularFormInput(
                controller: nameController,
                hintText: 'Name',
                validator: (value) {
                  if (value != null) {
                    if (value.isEmpty) {
                      return 'Nama tidak boleh kosong!';
                    } else if (value.length < 3) {
                      return 'Nama minimal 3 karakter';
                    }
                  }

                  return null;
                },
              ),
              RegularFormInput(
                controller: emailController,
                hintText: 'Email',
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value != null) {
                    if (value.isEmpty) {
                      return 'Email tidak boleh kosong!';
                    } else if (!value.contains('@')) {
                      return 'Format email tidak valid!';
                    }
                  }

                  return null;
                },
              ),
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(hintText: 'Password'),
                validator: (value) {
                  if (value != null) {
                    if (value.isEmpty) {
                      return 'Password tidak boleh kosong!';
                    } else if (value.length < 6) {
                      return 'Password minimal 6 karakter!';
                    }
                  }

                  return null;
                },
              ),
              Row(
                spacing: 4,
                children: [
                  Checkbox(
                    value: isAccept,
                    onChanged: (value) {
                      setState(() {
                        isAccept = !isAccept;
                      });
                    },
                  ),
                  Expanded(
                    child: Text(
                      'Dengan menekan daftar anda setuju dengan syarat dan ketentuan kebijakan kami',
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState?.validate() == true) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => ProfilePage()),
                      (_) => false,
                    );
                  }
                },
                child: Text('Daftar'),
              ),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: 'Sudah punya akun? ',
                  style: Theme.of(context).textTheme.bodyMedium,
                  children: [
                    TextSpan(
                      text: 'Masuk',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pop(context);
                        },
                      style: const TextStyle(
                          color: Color(0xFFC62828),
                          fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RegularFormInput extends StatelessWidget {
  const RegularFormInput({
    super.key,
    required this.controller,
    required this.hintText,
    this.keyboardType,
    this.validator,
  });

  final TextEditingController controller;
  final String hintText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(hintText: hintText),
      keyboardType: keyboardType,
      validator: validator,
    );
  }
}