import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage('assets/images/profile.jpg'),
              ),
              const SizedBox(height: 20),
              Text(
                'Basher Shafiul',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Student ID: 2024991030',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 16),
              Text(
                'Recipe Explorer',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const Text('Version 1.0.0'),
              const SizedBox(height: 8),
              const Text(
                'Mobile App Design (Flutter) Final Project\nSemester 2026-2',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Recipe data from TheMealDB',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
