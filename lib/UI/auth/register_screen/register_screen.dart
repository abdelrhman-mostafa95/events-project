import 'package:events_project/Data/models/otp_verify_request_model.dart';
import 'package:events_project/Data/models/register_request_model.dart';
import 'package:events_project/Data/repository/auth_repository.dart';
import 'package:events_project/UI/auth/register_screen/register_cubit/register_cubit.dart';
import 'package:events_project/UI/auth/register_screen/register_cubit/register_state.dart';
import 'package:events_project/UI/core/widgets/custom_text_field.dart';
import 'package:events_project/UI/core/widgets/link_text.dart';
import 'package:events_project/UI/core/widgets/phone_input_field.dart';
import 'package:events_project/UI/core/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();

  void _register(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      final model = RegisterRequestModel(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        password: _passwordController.text.trim(),
      );
      context.read<RegisterCubit>().sendOtp(model);
    }
  }

  void _showOtpDialog(BuildContext context, String email) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Enter OTP"),
          content: TextField(
            controller: _otpController,
            decoration: const InputDecoration(
              hintText: "Write the OTP sent to your email",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                final otpModel = OtpVerifyRequestModel(
                  email: email,
                  otp: _otpController.text.trim(),
                );
                Navigator.pop(ctx);
                context.read<RegisterCubit>().verifyOtp(otpModel);
              },
              child: const Text("Verify"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(AuthRepository()),
      child: BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterOtpSent) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("OTP sent to your email!")),
            );
            _showOtpDialog(context, _emailController.text.trim());
          } else if (state is RegisterVerified) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Registration successful! 🎉")),
            );
            debugPrint("✅ User ID: ${state.user.id}");
            debugPrint("✅ Name: ${state.user.name}");
          } else if (state is RegisterError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Error: ${state.message}")));
          }
        },
        builder: (context, state) {
          final isLoading = state is RegisterLoading;
          return Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(24.0),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      const Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 40),
                      CustomTextField(
                        controller: _nameController,
                        hintText: "Enter your full name",
                        icon: Icons.person,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Full name is required";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _emailController,
                        hintText: "Enter your email",
                        icon: Icons.email,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email is required";
                          }
                          if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                            return "Enter a valid email";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _passwordController,
                        hintText: "Enter your password",
                        icon: Icons.lock,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      PhoneInputField(
                        controller: _phoneController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Phone number is required";
                          }
                          if (!RegExp(r'^\+?\d{10,15}$').hasMatch(value)) {
                            return "Enter a valid phone number";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(
                        text: isLoading ? "Processing..." : "Register",
                        onPressed: isLoading ? null : () => _register(context),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Already have an account? "),
                          LinkText(
                            text: "Login",
                            onTap: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
