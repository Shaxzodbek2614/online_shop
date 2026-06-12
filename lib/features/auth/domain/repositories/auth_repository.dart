import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> register({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
  });

  Future<UserEntity> login({
    required String email,
    required String password,
  });

  Future<void> logout();

  Future<UserEntity?> getCurrentUser();

  Future<bool> isAuthenticated();
}