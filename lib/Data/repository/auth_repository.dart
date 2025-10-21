import 'package:dio/dio.dart';
import 'package:events_project/Data/network/api_constants.dart';
import 'package:events_project/Data/network/api_manager.dart';
import '../models/register_request_model.dart';
import '../models/otp_verify_request_model.dart';
import '../models/user_model.dart';

class AuthRepository {
  final Dio _dio = ApiManager.dio;

  Future<void> sendRegistrationOtp(RegisterRequestModel model) async {
    await _dio.post(ApiConstants.registerSendOtp, data: model.toJson());
  }

  Future<UserModel> verifyRegistrationOtp(OtpVerifyRequestModel model) async {
    final response = await _dio.post(
      ApiConstants.registerVerifyOtp,
      data: model.toJson(),
    );
    final user = response.data['user'];
    return UserModel.fromJson(user);
  }
}
