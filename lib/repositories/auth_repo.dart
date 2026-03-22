import 'package:mvvm_template/data/network/network_api_service.dart';
import 'package:mvvm_template/core/constants/api_constants.dart';

class AuthRepository {
  final _apiService = NetworkApiService();

  Future<dynamic> loginApi(dynamic data) async {
    dynamic response = await _apiService.postApi(data, ApiConstants.loginUrl);
    return response;
  }
}
