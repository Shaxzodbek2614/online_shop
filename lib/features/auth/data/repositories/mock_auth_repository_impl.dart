import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

class MockAuthRepositoryImpl implements AuthRepository {
  final SharedPreferences _sharedPreferences;

  static const String _userKey = 'mock_user';
  static const String _isAuthKey = 'mock_is_auth';

  // Mock users "database"
  final List<Map<String, dynamic>> _mockUsers = [];

  MockAuthRepositoryImpl(this._sharedPreferences);

  @override
  Future<UserEntity> register({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Email already exists check
    final exists = _mockUsers.any((u) => u['email'] == email);
    if (exists) {
      throw Exception('Bu email allaqachon ro\'yxatdan o\'tgan');
    }

    final user = UserEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
      isVerified: false,
      createdAt: DateTime.now(),
    );

    // Save mock user
    _mockUsers.add({
      'email': email,
      'password': password,
      'user': _userToJson(user),
    });

    // Save to local
    await _saveSession(user);

    return user;
  }

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    final mockUser = _mockUsers.firstWhere(
          (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );

    if (mockUser.isEmpty) {
      throw Exception('Email yoki parol noto\'g\'ri');
    }

    final user = _userFromJson(mockUser['user'] as Map<String, dynamic>);
    await _saveSession(user);

    return user;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    await _sharedPreferences.remove(_userKey);
    await _sharedPreferences.setBool(_isAuthKey, false);
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final userJson = _sharedPreferences.getString(_userKey);
    if (userJson == null) return null;
    return _userFromJson(jsonDecode(userJson) as Map<String, dynamic>);
  }

  @override
  Future<bool> isAuthenticated() async {
    return _sharedPreferences.getBool(_isAuthKey) ?? false;
  }

  // Helpers
  Future<void> _saveSession(UserEntity user) async {
    await _sharedPreferences.setString(_userKey, jsonEncode(_userToJson(user)));
    await _sharedPreferences.setBool(_isAuthKey, true);
  }

  Map<String, dynamic> _userToJson(UserEntity user) => {
    'id': user.id,
    'full_name': user.fullName,
    'email': user.email,
    'phone_number': user.phoneNumber,
    'avatar_url': user.avatarUrl,
    'is_verified': user.isVerified,
    'created_at': user.createdAt.toIso8601String(),
  };

  UserEntity _userFromJson(Map<String, dynamic> json) => UserEntity(
    id: json['id'] as String,
    fullName: json['full_name'] as String,
    email: json['email'] as String,
    phoneNumber: json['phone_number'] as String,
    avatarUrl: json['avatar_url'] as String?,
    isVerified: json['is_verified'] as bool,
    createdAt: DateTime.parse(json['created_at'] as String),
  );
}