import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/post.dart';
import '../models/user.dart';

/// Service untuk komunikasi HTTP dengan REST API.
///
/// Class ini menangani request GET ke JSONPlaceholder API
/// dengan penanganan error yang terpusat.
class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration _timeout = Duration(seconds: 10);

  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Mengambil daftar semua user.
  Future<List<User>> getUsers() async {
    final data = await _get('/users') as List<dynamic>;
    return data.map((json) => User.fromJson(json)).toList();
  }

  /// Mengambil user berdasarkan [id].
  Future<User> getUserById(int id) async {
    final data = await _get('/users/$id') as Map<String, dynamic>;
    return User.fromJson(data);
  }

  /// Mengambil daftar semua postingan (Latihan 1).
  Future<List<Post>> getPosts() async {
    final data = await _get('/posts') as List<dynamic>;
    return data.map((json) => Post.fromJson(json)).toList();
  }

  /// Request GET terpusat agar timeout dan error konsisten.
  Future<dynamic> _get(String endpoint) async {
    try {
      _logRequest('GET', endpoint);

      final response = await _client
          .get(Uri.parse('$_baseUrl$endpoint'))
          .timeout(_timeout);

      _logResponse(response.statusCode);

      if (response.statusCode != 200) {
        throw Exception(
          'Gagal memuat data. Status: ${response.statusCode}',
        );
      }

      return jsonDecode(response.body);
    } on TimeoutException {
      throw Exception('Request timeout. Periksa koneksi internet Anda.');
    } on http.ClientException {
      throw Exception('Tidak ada koneksi internet. Periksa jaringan Anda.');
    } on FormatException {
      throw Exception('Format data tidak valid.');
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }

  /// Logging request yang aman.
  void _logRequest(String method, String endpoint) {
    debugPrint('[$method] $endpoint');
  }

  /// Logging response yang aman (hanya status code).
  void _logResponse(int statusCode) {
    debugPrint('Response status: $statusCode');
  }

  /// Menutup client.
  void dispose() {
    _client.close();
  }
}
