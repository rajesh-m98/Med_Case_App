import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';

class ApiService {
  late final String baseUrl;
  final Duration timeout = const Duration(seconds: 30);

  ApiService() {
    // Debug info
    debugPrint('ApiService Info: Platform.isAndroid = ${Platform.isAndroid}');

    // Using LAN IP which works for both Emulator and Physical Device
    // ensuring the backend is accessible from the network.
    const String hostIp = '192.168.0.105';
    baseUrl = 'http://$hostIp:3000/api';

    debugPrint('ApiService: Base URL set to $baseUrl');
  }

  // --- GET Request ---
  Future<dynamic> get(String endpoint) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    debugPrint('GET Request: $uri');

    try {
      final response = await http
          .get(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          )
          .timeout(timeout);

      debugPrint('Response Status: ${response.statusCode}');
      debugPrint('Response Body: ${response.body}');

      return _processResponse(response);
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }

  // --- POST Request ---
  Future<dynamic> post(String endpoint, {Map<String, dynamic>? data}) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    debugPrint('POST Request: $uri');
    debugPrint('Body: $data');

    try {
      final response = await http
          .post(
            uri,
            body: data != null ? jsonEncode(data) : null,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          )
          .timeout(timeout);

      debugPrint('Response Status: ${response.statusCode}');
      debugPrint('Response Body: ${response.body}');

      return _processResponse(response);
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }

  // --- PUT Request ---
  Future<dynamic> put(String endpoint, {Map<String, dynamic>? data}) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    debugPrint('PUT Request: $uri');
    debugPrint('Body: $data');

    try {
      final response = await http
          .put(
            uri,
            body: data != null ? jsonEncode(data) : null,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          )
          .timeout(timeout);

      debugPrint('Response Status: ${response.statusCode}');
      debugPrint('Response Body: ${response.body}');

      if (response.statusCode == 204) return null; // No Content

      return _processResponse(response);
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }

  // --- DELETE Request ---
  Future<dynamic> delete(String endpoint) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    debugPrint('DELETE Request: $uri');

    try {
      final response = await http
          .delete(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          )
          .timeout(timeout);

      debugPrint('Response Status: ${response.statusCode}');

      if (response.statusCode == 204) return null; // No Content

      return _processResponse(response);
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }

  // Helper to handle status codes
  dynamic _processResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      // Success
      return jsonDecode(response.body);
    } else {
      // Error
      try {
        final errorBody = jsonDecode(response.body);
        throw Exception(
          errorBody['error'] ?? 'Request Failed: ${response.statusCode}',
        );
      } catch (e) {
        throw Exception('Request Failed: ${response.statusCode}');
      }
    }
  }
}

final apiService = ApiService();
