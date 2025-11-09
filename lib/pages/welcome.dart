import 'package:flutter/material.dart';
import 'package:revisi_uts/pages/sigin.dart';
import 'package:revisi_uts/pages/sigup.dart';
import 'package:revisi_uts/widget/bgbutton.dart';
import 'package:revisi_uts/widget/bgscreen.dart';

class WelPage extends StatelessWidget {
  const WelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BgScreen(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Header Text
              Expanded(
                flex: 0,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'images/logo1.png', 
                        width: 200,
                        height: 200,
                      ),
                      const SizedBox(height: 0.3),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Welcome\n',
                              style: TextStyle(
                                fontSize: 40.0,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            TextSpan(
                              text: '\nEnter Personal Detail to You Employed Akun',
                              style: TextStyle(
                                fontSize: 20.0,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 0,
                child: Row(
                  children: [
                    Expanded(
                      child: BgButton(
                        buttonText: 'Sign In',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignInScreen(),
                            ),
                          );
                        },
                        color: Colors.transparent,
                        textColor: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: BgButton(
                        buttonText: 'Sign Up',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignUpScreen(),
                            ),
                          );
                        },
                        color: Colors.white,
                        textColor: const Color(0xFF416FDF),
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
