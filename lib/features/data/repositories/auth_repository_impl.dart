import 'package:provider_and_database/features/data/datasources/firebase_auth_datasource.dart';
import 'package:provider_and_database/features/data/models/user_dto.dart';
import 'package:provider_and_database/features/domain/entities/user_entity.dart';
import 'package:provider_and_database/features/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDataSource dataSource;

  AuthRepositoryImpl(this.dataSource);

  @override
  Future<UserEntity> login(String email, String password) async {
    final user = await dataSource.login(email, password);
    return UserDTO.fromFirebaseUser(user);
  }

  @override
  Future<UserEntity> register(String email, String password, String username) async {
    final user = await dataSource.register(email, password, username);
    return UserDTO.fromFirebaseUser(user);
  }

  @override
  Future<void> updateUsername(String newUsername) {
    return dataSource.updateUsername(newUsername);
  }

  @override
  Future<void> deleteAccount() {
    return dataSource.deleteAccount();
  }

  @override
  Future<void> logout() {
    return dataSource.logout();
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final user = dataSource.getCurrentFirebaseUser();
    if (user == null) return null;
    return UserDTO.fromFirebaseUser(user);
  }
}
