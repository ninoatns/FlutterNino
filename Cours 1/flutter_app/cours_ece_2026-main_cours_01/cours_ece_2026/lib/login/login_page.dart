import 'package:flutter/material.dart';
import 'package:cours_01/res/colors.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Log in or sign up',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          ChampEmail(),
          BoutonContinuer(onPressed: () {
            print('Bouton cliqué !');
          }),
          OrSeparateur(),
          BoutonLoginRS(),
        ],
      ),
    );
  }
}


class ChampEmail extends StatelessWidget {
  const ChampEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text('Email Address');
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
    return InkWell(
      onTap: onPressed,
      child: const Text('Continuer'),
    );
  }
}

class OrSeparateur extends StatelessWidget {
  const OrSeparateur({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text('Or');
  }
}

class BoutonLoginRS extends StatelessWidget {
  const BoutonLoginRS({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text('Continuer avec');
  }
}