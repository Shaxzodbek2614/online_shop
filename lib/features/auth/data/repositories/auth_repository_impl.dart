import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../datasources/auth_local_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  @override
  Future<UserEntity> register({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    final response = await _remoteDataSource.register(
      fullName: fullName,
      email: email,
      password: password,
      phoneNumber: phoneNumber,
    );

    final user = UserModel.fromJson(response['user'] as Map<String, dynamic>);
    final token = response['access_token'] as String;

    await _localDataSource.saveToken(token);
    await _localDataSource.saveUser(user);

    return user;
  }

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    final response = await _remoteDataSource.login(
      email: email,
      password: password,
    );

    final user = UserModel.fromJson(response['user'] as Map<String, dynamic>);
    final token = response['access_token'] as String;

    await _localDataSource.saveToken(token);
    await _localDataSource.saveUser(user);

    return user;
  }

  @override
  Future<void> logout() async {
    await _remoteDataSource.logout();
    await _localDataSource.deleteToken();
    await _localDataSource.deleteUser();
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    return await _localDataSource.getUser();
  }

  @override
  Future<bool> isAuthenticated() async {
    return await _localDataSource.isAuthenticated();
  }
}