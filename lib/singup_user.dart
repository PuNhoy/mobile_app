import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignupUser extends StatefulWidget {
  const SignupUser({super.key});

  @override
  State<SignupUser> createState() => _SignupUserState();
}

class _SignupUserState extends State<SignupUser> {
  final txtFullName = TextEditingController();
  final txtEmail = TextEditingController();
  final txtPassword = TextEditingController();
  final txtConfirmPassword = TextEditingController();
  final _keyForm = GlobalKey<FormState>();

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;
  bool isLoading = false;

  void togglePasswordVisibility() {
    setState(() {
      isPasswordHidden = !isPasswordHidden;
    });
  }

  void toggleConfirmPasswordVisibility() {
    setState(() {
      isConfirmPasswordHidden = !isConfirmPasswordHidden;
    });
  }

  // Email validation function
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  // Full name validation function
  String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Full name is required';
    }
    if (value.trim().length < 2) {
      return 'Full name must be at least 2 characters';
    }
    return null;
  }

  // Password validation function
  String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  // Confirm password validation function
  String? validateConfirmPassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please confirm your password';
    }
    if (value != txtPassword.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  Future<void> signup(String fullName, String email, String password) async {
    try {
      setState(() => isLoading = true);

      // Create user in Firebase Auth
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      String userID = userCredential.user!.uid;

      // Store user info in Firestore
      await FirebaseFirestore.instance.collection('users').doc(userID).set({
        'fullName': fullName,
        'email': email,
        'createdAt': Timestamp.now(),
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Account created successfully!"),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context); // Go back to login
    } on FirebaseAuthException catch (e) {
      String errorMessage = e.message ?? "Something went wrong";
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Form(
        key: _keyForm,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              backgroundImage: AssetImage('assets/images/Me.jpg'),
              radius: 60,
            ),
            const SizedBox(height: 30),

            // Full Name
            _buildFormField(
              controller: txtFullName,
              label: "Full Name",
              icon: Icons.person,
              validator: validateFullName,
            ),
            const SizedBox(height: 20),

            // Email
            _buildFormField(
              controller: txtEmail,
              label: "Email",
              icon: Icons.email,
              validator: validateEmail,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),

            // Password
            _buildFormField(
              controller: txtPassword,
              label: "Password",
              icon: Icons.lock,
              obscureText: isPasswordHidden,
              validator: validatePassword,
              suffixIcon: IconButton(
                icon: Icon(
                  isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: togglePasswordVisibility,
              ),
            ),
            const SizedBox(height: 20),

            // Confirm Password
            _buildFormField(
              controller: txtConfirmPassword,
              label: "Confirm Password",
              icon: Icons.lock_outline,
              obscureText: isConfirmPasswordHidden,
              validator: validateConfirmPassword,
              suffixIcon: IconButton(
                icon: Icon(
                  isConfirmPasswordHidden
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: toggleConfirmPasswordVisibility,
              ),
            ),
            const SizedBox(height: 30),

            // Sign Up Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed:
                      isLoading
                          ? null
                          : () {
                            if (_keyForm.currentState!.validate()) {
                              String fullName = txtFullName.text.trim();
                              String email = txtEmail.text.trim();
                              String password = txtPassword.text.trim();

                              signup(fullName, email, password);
                            }
                          },
                  child:
                      isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                            'SIGN UP',
                            style: TextStyle(color: Colors.white),
                          ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Already have an account?"),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Login',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          prefixIcon: Icon(icon),
          suffixIcon: suffixIcon,
          errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
        ),
      ),
    );
  }
}
