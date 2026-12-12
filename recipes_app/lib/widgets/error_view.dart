import 'package:flutter/material.dart';

import '../repositories/recipe_exceptions.dart';

class ErrorView extends StatelessWidget {
  final Object error;
  final VoidCallback onRetry;

  const ErrorView({super.key, required this.error, required this.onRetry});

  String get message {
    if (error is NoInternetException) {
      return 'Ստուգեք ինտերնետ կապը';
    }

    if (error is ServerTimeoutException) {
      return 'Սերվերը չի պատասխանում';
    }

    if (error is RecipeNotFoundException) {
      return 'Բաղադրատոմսը չի գտնվել';
    }

    return 'Սերվերի սխալ, փորձեք ավելի ուշ';
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              size: 75,
              color: Colors.deepOrange,
            ),
            const SizedBox(height: 20),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Կրկին փորձել'),
            ),
          ],
        ),
      ),
    );
  }
}
