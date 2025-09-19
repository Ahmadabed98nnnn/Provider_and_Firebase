import '../entities/user_entity.dart';

abstract class UserRepository {
  Future<UserEntity?> login(String email, String password);
  Future<UserEntity?> register(String email, String password, String username);
  Future<void> logout();
  Future<UserEntity?> getCurrentUser();
  Future<void> changeUsername(String newUsername);
  Future<void> deleteAccount();
}
