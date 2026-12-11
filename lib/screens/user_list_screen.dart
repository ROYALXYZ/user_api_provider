import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/user.dart';
import '../providers/user_provider.dart';
import '../widgets/user_card.dart';
import 'post_list_screen.dart';
import 'user_detail_screen.dart';

/// Halaman untuk menampilkan daftar user dari API.
///
/// Halaman ini menggunakan context.select agar hanya bagian
/// yang berubah yang di-rebuild (Latihan 3).
class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);

    // Muat data setelah frame pertama
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<UserProvider>().fetchUsers();
      }
    });
  }

  @override
  void dispose() {
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() => _query = _searchController.text.trim().toLowerCase());
  }

  /// Filter daftar user berdasarkan nama atau email (Latihan 2).
  List<User> _filteredUsers(List<User> users) {
    if (_query.isEmpty) return users;
    return users
        .where(
          (user) =>
              user.name.toLowerCase().contains(_query) ||
              user.email.toLowerCase().contains(_query),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select((UserProvider p) => p.isLoading);
    final hasError = context.select((UserProvider p) => p.hasError);
    final errorMessage = context.select((UserProvider p) => p.errorMessage);
    final users = context.select((UserProvider p) => p.users);
    final isEmpty = context.select((UserProvider p) => p.isEmpty);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pengguna'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.article_outlined),
            tooltip: 'Daftar Postingan',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PostListScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Force Refresh',
            onPressed: () {
              // Latihan 5: tombol Force Refresh.
              context.read<UserProvider>().refresh();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari nama atau email...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        tooltip: 'Hapus pencarian',
                        onPressed: _searchController.clear,
                      ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                isDense: true,
              ),
            ),
          ),
          Expanded(
            child: _buildBody(
              isLoading: isLoading,
              hasError: hasError,
              errorMessage: errorMessage,
              users: users,
              isEmpty: isEmpty,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody({
    required bool isLoading,
    required bool hasError,
    required String? errorMessage,
    required List<User> users,
    required bool isEmpty,
  }) {
    // Loading state
    if (isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Memuat data...'),
          ],
        ),
      );
    }

    // Error state
    if (hasError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              const Text(
                'Terjadi Kesalahan',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                errorMessage ?? 'Kesalahan tidak diketahui',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<UserProvider>().refresh();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    // Empty state
    if (isEmpty) {
      return const Center(
        child: Text('Tidak ada data pengguna'),
      );
    }

    final filtered = _filteredUsers(users);

    if (filtered.isEmpty) {
      return Center(
        child: Text('Tidak ada pengguna yang cocok dengan "$_query"'),
      );
    }

    // Success state
    return RefreshIndicator(
      onRefresh: () async {
        await context.read<UserProvider>().refresh();
      },
      child: ListView.builder(
        itemCount: filtered.length,
        itemBuilder: (context, index) {
          final user = filtered[index];
          return UserCard(
            user: user,
            onTap: () => _showUserDetail(user),
          );
        },
      ),
    );
  }

  /// Detail ringkas dalam bottom sheet (panduan Langkah 6).
  void _showUserDetail(User user) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text('Username: ${user.username}'),
            Text('Email: ${user.email}'),
            Text('Telepon: ${user.phone}'),
            Text('Website: ${user.website}'),
            Text('Perusahaan: ${user.company.name}'),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  _openUserDetail(user);
                },
                icon: const Icon(Icons.person_outline),
                label: const Text('Lihat Detail Lengkap'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Tutup'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Halaman detail lengkap (Latihan 4).
  void _openUserDetail(User user) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UserDetailScreen(user: user),
      ),
    );
  }
}
