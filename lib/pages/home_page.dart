import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/newBackground2.jpg"), // replace with your image path
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          
          child: Padding(
            
            padding: const EdgeInsets.all(24.0),
            child: Column(
              
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 250),
                // Sign In Button
                _buildCustomButton(
                  context: context,
                  text: "  Sign in   ",
                  icon: Icons.login,
                  iconColor: Color(0xffEBAC20),
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                ),
                SizedBox(height: 20),

                // Sign Up Button
                _buildCustomButton(
                  context: context,
                  text: "  Sign up   ",
                  icon: Icons.person,
                  iconColor: Color(0xffEBAC20),
                  onPressed: () {
                    Navigator.pushNamed(context, '/signup');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Custom button builder
  Widget _buildCustomButton({
    required BuildContext context,
    required String text,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      
      style: ElevatedButton.styleFrom(
        
        backgroundColor: const Color.fromARGB(238, 255, 255, 255),
        foregroundColor: Colors.black,
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(90),
        ),
        elevation: 4,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: iconColor,
            child: Icon(icon, color: Colors.white),
            radius: 30,
          ),
          SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.w500,
              fontFamily: "Raleway",
              color: Color(0xff0A9184)
            ),
          ),
        ],
      ),
    );
  }
}
