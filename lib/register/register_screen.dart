/**
 * AUTHOR : Chonnawee Phiphatkul
 */
import 'package:flutter/material.dart';

import '../components/app_logo.dart';
import '../managers/user_manager.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _studentIdController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _userManager = UserManager();

  Future<void>? _registerResult;

  Future<void> _register(
    String firstName,
    String lastName,
    String studentId,
    String email,
    String password,
  ) async {
    final result = await _userManager.register(
      firstName,
      lastName,
      studentId,
      email,
      password,
    );

    if (!mounted) return;

    if (result!.isSuccess) {
      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Register Successful"),
          content: Text("You have already registered."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Go to Login"),
            ),
          ],
        ),
      );

      Navigator.of(context).pop();
    } else {
      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Registration Failed"),
          content: Text(result.message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Dismiss"),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: _registerResult,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text("Registering"),
                ],
              ),
            );
          }
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(snapshot.error.toString()),
                ],
              ),
            );
          }

          return Form(
            key: _formKey,
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.indigo,
                        Colors.blue.withValues(alpha: 1.0),
                        Colors.indigo.shade800,
                      ],
                      begin: AlignmentGeometry.topLeft,
                      end: AlignmentGeometry.bottomRight,
                      stops: [0.0, 0.3, 0.9],
                    ),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AppLogo(),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Center(
                                  child: Text(
                                    "Register Form",
                                    style: TextTheme.of(context).titleLarge
                                        ?.copyWith(color: Colors.grey.shade800),
                                  ),
                                ),
                                SizedBox(height: 16),
                                TextFormField(
                                  controller: _firstNameController,
                                  autocorrect: false,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    hint: Text("Ex. James"),
                                    label: Text("First Name"),
                                    contentPadding: EdgeInsets.all(2),
                                  ),
                                  validator: (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return "First name is required.";
                                    }

                                    return null;
                                  },
                                  autofocus: true,
                                ),
                                SizedBox(height: 12),
                                TextFormField(
                                  controller: _lastNameController,
                                  autocorrect: false,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    hint: Text("Ex. Bond"),
                                    label: Text("Last Name"),
                                    contentPadding: EdgeInsets.all(2),
                                  ),
                                  validator: (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return "Last name is required.";
                                    }

                                    return null;
                                  },
                                  autofocus: true,
                                ),
                                SizedBox(height: 12),
                                TextFormField(
                                  controller: _studentIdController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    hint: Text("Ex. 1660700000"),
                                    label: Text("Student ID"),
                                    contentPadding: EdgeInsets.all(2),
                                  ),
                                  validator: (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return "Student ID is required.";
                                    }

                                    if (value.length != 10) {
                                      return "Student ID must have 10 digits";
                                    }

                                    return null;
                                  },
                                  autofocus: true,
                                ),
                                SizedBox(height: 12),
                                TextFormField(
                                  controller: _emailController,
                                  autocorrect: false,
                                  textCapitalization: TextCapitalization.none,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    hint: Text("Ex. firstname.last@bu.ac.th"),
                                    label: Text("Email Address"),
                                    contentPadding: EdgeInsets.all(2),
                                  ),
                                  validator: (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return "Email is required.";
                                    }

                                    if (!value.contains("@")) {
                                      return "Please recheck your email address.";
                                    }

                                    return null;
                                  },
                                  autofocus: true,
                                ),
                                SizedBox(height: 12),
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: true,
                                  autocorrect: false,
                                  textCapitalization: TextCapitalization.none,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    label: Text("Password"),
                                    contentPadding: EdgeInsets.all(2),
                                  ),
                                  validator: (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return "Password is required.";
                                    }

                                    if (value.length < 6) {
                                      return "Password must be at least 6 characters.";
                                    }
                                    return null;
                                  },
                                  autofocus: true,
                                ),
                                SizedBox(height: 12),
                                TextFormField(
                                  controller: _confirmPasswordController,
                                  obscureText: true,
                                  autocorrect: false,
                                  textCapitalization: TextCapitalization.none,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    label: Text("Confirm Password"),
                                    contentPadding: EdgeInsets.all(2),
                                  ),
                                  validator: (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return "Confirm Password is required.";
                                    }
                                    if (value != _passwordController.text) {
                                      return "Password does not match.";
                                    }
                                    return null;
                                  },
                                  autofocus: true,
                                ),
                                SizedBox(height: 20),
                                FilledButton.icon(
                                  onPressed: () async {
                                    if (_formKey.currentState!.validate()) {
                                      setState(() {
                                        _registerResult = _register(
                                          _firstNameController.text,
                                          _lastNameController.text,
                                          _studentIdController.text,
                                          _emailController.text,
                                          _passwordController.text,
                                        );
                                      });
                                    }
                                  },
                                  label: Text("Register"),
                                  icon: Icon(Icons.app_registration),
                                ),
                                SizedBox(height: 16),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Center(child: Text("Cancel")),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
