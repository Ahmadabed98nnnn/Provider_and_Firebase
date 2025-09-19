import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider_and_database/features/domain/entities/user_entity.dart';

class UserDTO extends UserEntity {
  UserDTO({required super.id, required super.email, required super.username});

  factory UserDTO.fromFirebaseUser(User user) {
    return UserDTO(
      id: user.uid,
      email: user.email ?? "",
      username: user.displayName ?? "",
    );
  }
}
