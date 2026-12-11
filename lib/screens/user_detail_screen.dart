import 'package:flutter/material.dart';

import '../models/user.dart';

/// Halaman detail user lengkap (Latihan 4).
class UserDetailScreen extends StatelessWidget {
  final User user;

  const UserDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pengguna'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: Colors.deepPurple,
              child: Text(
                user.initial,
                style: const TextStyle(
                  fontSize: 32,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              user.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Center(
            child: Text(
              '@${user.username}',
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          const SizedBox(height: 16),
          _DetailCard(
            title: 'Kontak',
            icon: Icons.contact_mail_outlined,
            children: [
              _DetailRow(label: 'Email', value: user.email),
              _DetailRow(label: 'Telepon', value: user.phone),
              _DetailRow(label: 'Website', value: user.website),
            ],
          ),
          _DetailCard(
            title: 'Alamat',
            icon: Icons.location_on_outlined,
            children: [
              _DetailRow(label: 'Jalan', value: user.address.street),
              _DetailRow(label: 'Suite', value: user.address.suite),
              _DetailRow(label: 'Kota', value: user.address.city),
              _DetailRow(label: 'Kode Pos', value: user.address.zipcode),
              _DetailRow(
                label: 'Geo',
                value: '${user.address.geo.lat}, ${user.address.geo.lng}',
              ),
            ],
          ),
          _DetailCard(
            title: 'Perusahaan',
            icon: Icons.business_outlined,
            children: [
              _DetailRow(label: 'Nama', value: user.company.name),
              _DetailRow(
                label: 'Catch Phrase',
                value: user.company.catchPhrase,
              ),
              _DetailRow(label: 'Bidang', value: user.company.bs),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _DetailCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.deepPurple),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
