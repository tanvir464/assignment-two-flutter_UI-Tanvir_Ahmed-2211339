import 'package:flutter/material.dart';
import 'main_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildCommonAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'User Profile',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),

            const SizedBox(height: 28),

            // ── Avatar ──────────────────────────────────────────────────
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF4F47E5),
                ),
                child: const Center(
                  child: Text(
                    'TA',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 36),

            // ── Profile fields (stacked: label above, value below) ───────
            const _ProfileField(label: 'Name', value: 'Tanvir Ahmed'),
            const Divider(height: 1, color: Color(0xFFF3F4F6)),
            const _ProfileField(label: 'Student ID', value: '2211339'),
            const Divider(height: 1, color: Color(0xFFF3F4F6)),
            const _ProfileField(label: 'Email', value: '2211339@iub.edu.bd'),
            const Divider(height: 1, color: Color(0xFFF3F4F6)),

            // ── Bio ─────────────────────────────────────────────────────
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bio / Story',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Software Engineer at UpStal Software — building web apps, mobile apps, and backend systems\n\n'
                    'ICPC Asia Dhaka Regional 2024 · NCPC 2024 · Vice Chairperson, IUB Programming Club\n\n'
                    'Specialized in Next.js, React Native/Expo, Django REST Framework, and DevOps',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF1A1A2E),
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileField extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF6B7280),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A2E),
            ),
          ),
        ],
      ),
    );
  }
}
