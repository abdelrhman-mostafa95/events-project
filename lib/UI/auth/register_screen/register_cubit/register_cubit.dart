import 'package:bloc/bloc.dart';
import 'package:events_project/Data/models/otp_verify_request_model.dart';
import 'package:events_project/Data/models/register_request_model.dart';
import 'package:events_project/Data/repository/auth_repository.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepository _repository;

  RegisterCubit(this._repository) : super(RegisterInitial());

  Future<void> sendOtp(RegisterRequestModel model) async {
    emit(RegisterLoading());
    try {
      await _repository.sendRegistrationOtp(model);
      emit(RegisterOtpSent());
    } catch (e) {
      emit(RegisterError(e.toString()));
    }
  }

  Future<void> verifyOtp(OtpVerifyRequestModel model) async {
    emit(RegisterLoading());
    try {
      final user = await _repository.verifyRegistrationOtp(model);
      emit(RegisterVerified(user));
    } catch (e) {
      emit(RegisterError(e.toString()));
    }
  }
}
