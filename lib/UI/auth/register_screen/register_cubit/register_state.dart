import 'package:events_project/Data/models/user_model.dart';

abstract class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterLoading extends RegisterState {}

class RegisterOtpSent extends RegisterState {}

class RegisterVerified extends RegisterState {
  final UserModel user;
  RegisterVerified(this.user);
}

class RegisterError extends RegisterState {
  final String message;
  RegisterError(this.message);
}
