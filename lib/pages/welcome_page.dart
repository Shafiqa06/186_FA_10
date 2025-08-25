import 'package:flutter/material.dart';
import 'package:pawfect_match/pages/login_page.dart';
import 'package:pawfect_match/pages/signup_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(

            child:Opacity(opacity: 0.3,
                child: Image.asset('assets/meaw.jpeg', fit: BoxFit.fill)),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: height * 0.20),
                Text(
                  'Pawfect Match',
                  style: TextStyle(
                      color: Colors.brown[900],
                      fontSize: 35,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.bold
                  ),
                ),
                SizedBox(height: height * 0.02),
                Text(
                  'Find Your Forever Friend',
                  style: TextStyle(
                      color: Colors.brown[900],
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(height: height * 0.30),
                Opacity(
                  opacity: 0.9,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 50, vertical: 15),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    },
                    child: const Text(
                      'Sign in',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),

                ),
                const SizedBox(height: 20),

                Opacity(
                  opacity: 0.9,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown[600],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 15),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SignUpPage()),
                      );
                    },
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),

                SizedBox(height: height * 0.05),

              ],
            ),
          ),
        ],
      ),
    );
  }
}