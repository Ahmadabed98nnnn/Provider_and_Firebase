import 'package:provider_and_database/features/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(String email, String password);
  Future<UserEntity> register(String email, String password, String username);
  Future<void> updateUsername(String newUsername);
  Future<void> deleteAccount();
  Future<void> logout();
  Future<UserEntity?> getCurrentUser();
}
