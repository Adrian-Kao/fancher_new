import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  bool _loading = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      // 🔐 Firebase 登入
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text.trim(),
      );

      // ✅ 成功後不用跳頁
      // AuthGate 會自動帶你進主畫面
    } on FirebaseAuthException catch (e) {
      String msg = '登入失敗';

      if (e.code == 'user-not-found') {
        msg = '此帳號尚未註冊';
      } else if (e.code == 'wrong-password') {
        msg = '密碼錯誤';
      } else if (e.code == 'invalid-email') {
        msg = 'Email 格式錯誤';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg)),
      );
    }

    if (mounted) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F2FB),

      appBar: AppBar(
        title: const Text('登入', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 30),

              const Text(
                '歡迎回來 👋',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // Email
              TextFormField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,

                decoration: _inputDeco('Email', Icons.email),

                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return '請輸入 Email';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // 密碼
              TextFormField(
                controller: _passwordCtrl,
                obscureText: true,

                decoration: _inputDeco('密碼', Icons.lock),

                validator: (v) {
                  if (v == null || v.length < 6) {
                    return '密碼至少 6 碼';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              // 登入按鈕
              SizedBox(
                width: double.infinity,
                height: 52,

                child: ElevatedButton(
                  onPressed: _loading ? null : _login,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

                  child: _loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                    '登入',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDeco(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),

      filled: true,
      fillColor: Colors.white,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }
}
