import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class AddGuardScreen extends StatelessWidget {
  const AddGuardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        title: const Text("Add Guard"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _input("Guard Name"),
            const SizedBox(height: 12),
            _input("Phone Number"),
            const SizedBox(height: 12),
            _input("Shift (Day/Night)"),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: accent,
                  padding: const EdgeInsets.all(14),
                ),
                child: const Text("Save Guard"),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _input(String hint) {
    return TextField(
      style: const TextStyle(color: textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: textSecondary),
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}