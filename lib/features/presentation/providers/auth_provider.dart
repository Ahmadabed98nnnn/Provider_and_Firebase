import 'package:flutter/material.dart';
import 'package:provider_and_database/features/domain/entities/user_entity.dart';
import 'package:provider_and_database/features/domain/repositories/auth_repository.dart';

class AuthenticationProvider extends ChangeNotifier {
  final AuthRepository repository;

  AuthenticationProvider(this.repository);

  UserEntity? _user;
  bool _isLoading = false;
  String? _error;

  UserEntity? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadCurrentUser() async {
    _isLoading = true;
    notifyListeners();
    try {
      _user = await repository.getCurrentUser();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    try {
      final u = await repository.login(email, password);
      _user = u;
      _error = null;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(String email, String password, String username) async {
    _isLoading = true;
    notifyListeners();
    try {
      final u = await repository.register(email, password, username);
      _user = u;
      _error = null;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await repository.logout();
    _user = null;
    notifyListeners();
  }

  Future<void> changeUsername(String newUsername) async {
    if (_user == null) return;
    await repository.updateUsername(newUsername);
    _user = UserEntity(
      id: _user!.id,
      email: _user!.email,
      username: newUsername,
    );
    notifyListeners();
  }

  Future<void> deleteAccount() async {
    await repository.deleteAccount();
    _user = null;
    notifyListeners();
  }
}
