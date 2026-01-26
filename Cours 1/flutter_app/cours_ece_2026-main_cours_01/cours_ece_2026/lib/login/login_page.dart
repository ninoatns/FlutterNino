import 'package:cours_01/res/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String _email = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Log in or sign up',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Column(
          children: [
            ChampEmail(
              onChanged: (String value) {
                setState(() {
                  _email = value;
                });
              },
            ),
            const SizedBox(height: 24),
            BoutonContinuer(
              onPressed: _email.isNotEmpty ? () {
                print('Bouton cliqué !');
              } : null,
            ),
            const SizedBox(height: 40),
            const OrSeparateur(),
            const SizedBox(height: 40),
            BoutonLoginRS(
              rs: 'Apple',
              lienLogo: 'assets/apple_logo.svg',
              onPressed: () {
                print('Continue with Apple');
              },
            ),
            const SizedBox(height: 16),
            BoutonLoginRS(
              rs: 'Google',
              lienLogo: 'assets/google_logo.svg',
              onPressed: () {
                print('Continue with Google');
              },
            ),
            const SizedBox(height: 16),
            BoutonLoginRS(
              rs: 'Facebook',
              lienLogo: 'assets/facebook_logo.svg',
              onPressed: () {
                print('Continue with Facebook');
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ChampEmail extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const ChampEmail({
    super.key,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      autofocus: false,
      onChanged: onChanged,
      style: TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.email_outlined),
        hintText: 'Email Address',
        hintStyle: TextStyle(color: AppColors.textSecondary),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: AppColors.inputFieldActiveBackground),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: AppColors.inputFieldInactiveBackground),
        ),
      ),
    );
  }
}

class BoutonContinuer extends StatelessWidget {
  final VoidCallback? onPressed;
  const BoutonContinuer({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        foregroundColor: AppColors.buttonPrimaryText,
        backgroundColor: AppColors.buttonPrimaryBackground,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
      onPressed: onPressed,
      child: const Text(
        'Continuer',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class OrSeparateur extends StatelessWidget {
  const OrSeparateur({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 10,
      children: [
        Expanded(
          child: Divider(),
        ),
        Text(
          'Or',
          style: TextStyle(
            color: AppColors.textSecondary,
          ),
        ),
        Expanded(
          child: Divider(),
        ),
      ],
    );
  }
}

class BoutonLoginRS extends StatelessWidget {
  final String rs;
  final String lienLogo;
  final VoidCallback? onPressed;

  const BoutonLoginRS({
    super.key,
    required this.rs,
    required this.lienLogo,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.buttonSecondaryBackground,
        foregroundColor: AppColors.buttonSecondaryText,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            lienLogo,
            width: 24,
          ),
          Expanded(
            child: Text(
              'Continue with $rs',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}