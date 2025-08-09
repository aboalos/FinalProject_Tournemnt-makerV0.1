import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _nameError;
  String? _mobileError;
  String? _emailError;
  String? _passwordError;

  // Realtime validation
  void _validateName(String value) {
    setState(() {
      _nameError = value.trim().isEmpty ? 'Name is required' : null;
    });
  }

  void _validateMobile(String value) {
    setState(() {
      if (value.trim().isEmpty) {
        _mobileError = 'Mobile number is required';
      } else if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
        _mobileError = 'Enter a valid 10-digit mobile number';
      } else {
        _mobileError = null;
      }
    });
  }

  void _validateEmail(String value) {
    setState(() {
      if (value.trim().isEmpty) {
        _emailError = 'Email is required';
      } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
          .hasMatch(value)) {
        _emailError = 'Enter a valid email address';
      } else {
        _emailError = null;
      }
    });
  }

  void _validatePassword(String value) {
    setState(() {
      if (value.isEmpty) {
        _passwordError = 'Password is required';
      } else if (value.length < 4) {
        _passwordError = 'At least 4 characters';
      } else if (!RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]+$')
          .hasMatch(value)) {
        _passwordError = 'Must contain letters & numbers';
      } else {
        _passwordError = null;
      }
    });
  }

  void _validateAndSubmit() {
    // Run final check
    _validateName(_nameController.text);
    _validateMobile(_mobileController.text);
    _validateEmail(_emailController.text);
    _validatePassword(_passwordController.text);

    if (_nameError == null &&
        _mobileError == null &&
        _emailError == null &&
        _passwordError == null) {
      
       Navigator.pushNamed(context, '/login');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Signup Successful!"),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      // ❌ Something wrong → show red snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fix the errors before signing up."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/img1.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Logo
          const Positioned(
            top: 134,
            left: 150,
            child: CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/LogoImg.jpg"),
            ),
          ),

          // Form
          Column(
            children: [
              const Spacer(),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 200),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(230, 255, 255, 255),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Title
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            'Sign',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff0A9184),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Up',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Color(0xffEBAC20),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),

                      // Fields with red outline
                      _buildInputField(
                        controller: _nameController,
                        icon: Icons.person,
                        hintText: 'Full Name',
                        errorText: _nameError,
                        onChanged: _validateName,
                      ),
                      _buildInputField(
                        controller: _mobileController,
                        icon: Icons.phone,
                        hintText: 'Mobile Number',
                        keyboardType: TextInputType.phone,
                        errorText: _mobileError,
                        onChanged: _validateMobile,
                      ),
                      _buildInputField(
                        controller: _emailController,
                        icon: Icons.email,
                        hintText: 'Email',
                        keyboardType: TextInputType.emailAddress,
                        errorText: _emailError,
                        onChanged: _validateEmail,
                      ),
                      _buildInputField(
                        controller: _passwordController,
                        icon: Icons.lock,
                        hintText: 'Password',
                        obscureText: true,
                        errorText: _passwordError,
                        onChanged: _validatePassword,
                      ),
                      const SizedBox(height: 10),

                      // Login link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Text(
                            " Have an account? ",
                            style: TextStyle(color: Colors.black87),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/login');
                            },
                            child: const Text(
                              " Log in.",
                              style: TextStyle(
                                color: Color(0xffEBAC20),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Sign Up button
                      _buildCustomButton(
                        context: context,
                        text: "Sign Up",
                        onPressed: _validateAndSubmit,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Input builder
  Widget _buildInputField({
    required TextEditingController controller,
    required IconData icon,
    required String hintText,
    required ValueChanged<String> onChanged,
    String? errorText,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 4),
          decoration: BoxDecoration(
            border: Border.all(
              color: errorText != null ? Colors.red : Colors.transparent,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(8),
            color: const Color.fromARGB(255, 245, 243, 243),
          ),
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            obscureText: obscureText,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              prefixIcon: Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xff0A9184),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    bottomLeft: Radius.circular(8),
                  ),
                ),
                child: Icon(icon, color: Colors.white),
              ),
              hintText: hintText,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(left: 12, bottom: 8),
            child: Text(
              errorText,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  // Button
  static Widget _buildCustomButton({
    required BuildContext context,
    required String text,
    required VoidCallback onPressed,
  }) {
    return Align(
      alignment: Alignment.centerRight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xffEBAC20),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          elevation: 4,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(width: 8),
            Text(
              text,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                fontFamily: "Raleway",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
